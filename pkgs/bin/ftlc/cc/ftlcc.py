#!/usr/bin/env python3

# cc for an ix build, on top of ftlc. What it does that ftlc does not:
#
# Objects. An object written by ftlc -c is not machine code. It holds the text
# of its one source file, and the absolute path and a hash of every header
# that file read. At the link ftlc reads those headers again and stops if one
# is gone or changed. In ix a library is linked by its users, long after its
# build directory is gone; and a configure script changes a file between two
# compiles and links both objects. So every object is compiled twice: once as
# the build asks, then again from a copy of its source and headers under
# FTLCC_KEEP, laid out as in the build directory. A file that changed gets a
# new copy next to the old one, the old one stays as it was. For a library
# FTLCC_KEEP is in its ${out}.
#
# Preprocessing first (ftlc -E, then ftlc -c of the text) would need no copy,
# but ftlc links by compiling all units as one program, and it expects what
# they share to come from shared header files: C++ templates that every unit
# carries in its own text fail to link.
#
# Options. ftlc stops at an option it does not know. It is dropped, with a
# line on stderr, and ftlc runs again.
#
# Shared libraries. ftlc writes static executables only. A link of a shared
# library makes an archive of its objects under the name asked for, as wrap_cc
# does for clang, and a later link takes it by -l or by path.
#
# Assembly. A link of objects and archives alone takes from an archive the
# members that define what is wanted, but an object of an assembly file lists
# nothing it defines. Such members go on the command line as objects.
#
# Libraries first. ftlc has one struct of a name for the whole program: the
# first definition it meets. A library that shows its users a short struct
# and keeps the full one to itself (struct term of ncurses) links only when
# its units come first.
#
# Autoconf. AC_CHECK_LIB and AC_CHECK_FUNC declare the function as char f()
# and link. For a function of a library ftlc compiled, that is a type error,
# or a crash of ftlc. If the objects of the link define the name, the answer
# is given without that program.

import os
import re
import sys
import filecmp
import hashlib
import subprocess

# the options that take the next argument: takes_value in ftlc's src/driver/main.cpp
VALUE = frozenset([
    '-o', '-x', '-I', '-j', '-l', '-L', '-MF', '-MT', '-MQ', '-isystem', '-iquote', '-idirafter',
    '-D', '-U', '-include', '--color', '--colour', '-Xlinker', '-Xassembler', '--param', '--pgo-train',
])

# the ones whose argument is a file or a directory ftlc reads
PATHS = ('-I', '-iquote', '-isystem', '-idirafter', '-include')

# the ones a second compile of the same source must not repeat
ONCE = ('-o', '-MF', '-MT', '-MQ')

# not a compile to an object, not a link
PLAIN = frozenset(['-E', '-S', '-M', '-MM', '-fsyntax-only', '--fix', '--fix-dry-run'])

SHARED = frozenset(['-shared', '--shared', '-bundle'])

OBJECTS = ('.o', '.a', '.obj', '.lo', '.os')

UNIT = b'ftlc-unit 1\n'
ARCHIVE = b'!<arch>\n'
ASSEMBLY = b'__asm__(".ftl_assembly_file;'
AUTOCONF = 'Override any GCC internal prototype'


def note(msg):
    print(f'ftlcc: {msg}', file=sys.stderr)


def under(path, root):
    return path == root or path.startswith(root + '/')


def read(path):
    with open(path, 'rb') as f:
        return f.read()


def write(path, data):
    # whole or not at all: a parallel build has many of us at the same files
    if os.path.dirname(path):
        os.makedirs(os.path.dirname(path), exist_ok=True)

    tmp = f'{path}.{os.getpid()}'

    with open(tmp, 'wb') as f:
        f.write(data)

    os.replace(tmp, path)


def is_archive(path):
    try:
        with open(path, 'rb') as f:
            return f.read(len(ARCHIVE)) == ARCHIVE
    except OSError:
        return False


def is_shared_name(path):
    name = os.path.basename(path)

    return name.endswith(('.so', '.dylib')) or '.so.' in name


def ar_read(path):
    data = read(path)

    if not data.startswith(ARCHIVE):
        return

    at = len(ARCHIVE)
    names = b''

    while at + 60 <= len(data):
        name = data[at:at + 16].decode().rstrip()
        size = int(data[at + 48:at + 58])
        body = data[at + 60:at + 60 + size]
        at += 60 + size + (size & 1)

        if name in ('/', '/SYM64/'):
            # the symbol table
            pass
        elif name == '//':
            names = body
        elif name[1:].isdigit():
            off = int(name[1:])

            yield names[off:names.index(b'/\n', off)].decode(), body
        else:
            yield name.rstrip('/'), body


def ar_write(path, members):
    def record(name, body):
        head = f'{name:<16}{0:<12}{0:<6}{0:<6}{"644":<8}{len(body):<10}`\n'.encode()

        return head + body + (b'\n' if len(body) & 1 else b'')

    names = b''
    where = {}

    for name, _ in members:
        if len(name) > 15 and name not in where:
            where[name] = len(names)
            names += name.encode() + b'/\n'

    res = ARCHIVE

    if names:
        res += record('//', names)

    for name, body in members:
        res += record(f'/{where[name]}' if name in where else name + '/', body)

    write(path, res)


def unit_defs(data):
    # the unit is plain text in the object: records of a key, a length and that many bytes
    at = data.find(UNIT)

    if at < 0:
        return

    at += len(UNIT)

    while at < len(data):
        end = data.find(b'\n', at)
        key, _, size = data[at:end].partition(b' ')

        if end < 0 or not size.isdigit():
            return

        value = data[end + 1:end + 1 + int(size)]
        at = end + 1 + int(size) + 1

        if key == b'defs':
            yield from value.decode(errors='replace').split('\n')
        elif key == b'source':
            return


def make_deps(text):
    # the prerequisites of a make rule, as ftlc -MD writes it
    res = []
    cur = ''
    rest = text.replace('\\\n', ' ').partition(': ')[2]
    i = 0

    while i < len(rest):
        c = rest[i]

        if c == '\\' and rest[i + 1:i + 2] in (' ', '\\', '#', ':'):
            cur += rest[i + 1]
            i += 2
        elif c == '$' and rest[i + 1:i + 2] == '$':
            cur += '$'
            i += 2
        else:
            if not c.isspace():
                cur += c
            elif cur:
                res.append(cur)
                cur = ''

            i += 1

    return res + [cur] if cur else res


class Wrapper:
    def __init__(self, args, root, keep):
        self.root = os.path.realpath(root) if root else None
        self.keep = keep
        self.stdin = None
        self.parse(args)

    def parse(self, args):
        self.args = args
        self.out = None
        # indexes in args
        self.sources = []
        self.objects = []
        self.libs = []
        self.lib_dirs = []

        want = None

        for i, a in enumerate(args):
            if want:
                if want == '-o':
                    self.out = a
                elif want == '-L':
                    self.lib_dirs.append(a)
                elif want == '-l':
                    self.libs.append(i - 1)

                want = None
            elif a in VALUE:
                want = a
            elif a.startswith('-o') and len(a) > 2:
                self.out = a[2:]
            elif a.startswith('-L'):
                self.lib_dirs.append(a[2:])
            elif a.startswith('-l'):
                self.libs.append(i)
            elif a == '-':
                self.sources.append(i)
            elif a.startswith('-'):
                pass
            elif a.endswith(OBJECTS) or is_archive(a):
                self.objects.append(i)
            else:
                self.sources.append(i)

    @property
    def scratch(self):
        return os.path.join(self.root or os.environ.get('TMPDIR', '/tmp'), 'ftlcc')

    def ftlc(self, args):
        # run it; drop what it does not take and run it again. The exit code, and the command that ran
        while True:
            p = subprocess.run(['ftlc'] + args, input=self.stdin, stderr=subprocess.PIPE)
            bad = None

            if p.returncode:
                for line in p.stderr.decode(errors='replace').split('\n'):
                    if line.startswith('ftlc: error:'):
                        bad = next((x for x in re.findall(r"'([^']+)'", line) if x.startswith('-') and x in args), bad)

            if not bad:
                sys.stderr.buffer.write(p.stderr)
                sys.stderr.flush()

                return p.returncode, args

            note(f'ftlc does not take {bad}, dropped')
            args = [a for a in args if a != bad]

    # objects

    def object(self, source):
        if self.out:
            return self.out

        return os.path.splitext(os.path.basename(self.args[source]))[0] + '.o'

    def kept(self, path, base):
        # where a file of the build directory is in a copy; other files stay where they are
        path = os.path.abspath(path)

        if base and under(path, self.root):
            return base + path

        return path

    def one(self, source, base=None):
        # the command for one source and nothing it writes; with base, what it reads comes from that copy
        res = []
        want = None

        for i, a in enumerate(self.args):
            if want:
                if want in PATHS:
                    res.append(self.kept(a, base))
                elif want not in ONCE:
                    res.append(a)

                want = None
            elif a in VALUE:
                want = a

                if a not in ONCE:
                    res.append(a)
            elif a.startswith('-o') and len(a) > 2:
                pass
            elif a.startswith('-M'):
                pass
            elif a.startswith('-Wp,') and ',-M' in a:
                pass
            elif i in self.sources:
                if i == source:
                    res.append(a if a == '-' else self.kept(a, base))
            elif a.startswith(PATHS):
                opt = next(p for p in PATHS if a.startswith(p))

                res.append(opt + self.kept(a[len(opt):], base))
            else:
                res.append(a)

        return res

    def reads(self, source):
        # the files the source reads, by the names it reads them under: a header may be a symlink,
        # and the object has only what the link leads to. ftlc -E writes no rule for an assembly file
        tmp = os.path.join(self.scratch, 'dep', str(os.getpid()))

        os.makedirs(os.path.dirname(tmp), exist_ok=True)

        args = self.one(source) + ['-MD', '-MF', tmp + '.d', '-MT', 'x', '-o', tmp + '.o']

        subprocess.run(['ftlc'] + args, input=self.stdin, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

        res = [] if self.args[source] == '-' else [os.path.abspath(self.args[source])]

        try:
            res += [os.path.abspath(x) for x in make_deps(read(tmp + '.d').decode(errors='replace'))]
        except OSError:
            pass

        for x in ('.d', '.o'):
            if os.path.isfile(tmp + x):
                os.unlink(tmp + x)

        return res

    def snapshot(self, files):
        # the first copy of the build directory where none of these files is kept with other contents
        files = [f for f in files if under(f, self.root) and os.path.isfile(f)]
        n = 0

        while True:
            base = os.path.join(self.keep, str(n))

            if all(not os.path.isfile(base + f) or filecmp.cmp(f, base + f, shallow=False) for f in files):
                break

            n += 1

        for f in files:
            if not os.path.isfile(base + f):
                write(base + f, read(f))

        return base

    def compile(self):
        if '-' in (self.args[i] for i in self.sources):
            self.stdin = sys.stdin.buffer.read()

        # as asked: the objects, the dependency files, the diagnostics
        rc, args = self.ftlc(self.args)

        if rc or not (self.root and self.keep):
            return rc

        self.parse(args)

        for source in self.sources:
            obj = self.object(source)

            if not os.path.isfile(obj):
                continue

            base = self.snapshot(self.reads(source))

            if rc := self.ftlc(self.one(source, base) + ['-o', obj])[0]:
                note(f'can not compile {self.args[source]} from its copy in {base}')

                return rc

        return 0

    # shared libraries

    def is_library(self):
        return SHARED.intersection(self.args) or (self.out and is_shared_name(self.out))

    def library(self):
        # an archive of the objects, under the name of the shared library
        members = []

        for i in self.objects:
            path = self.args[i]

            if is_archive(path):
                # its own static libraries, not those of other packages
                if not self.root or under(os.path.realpath(path), self.root):
                    members.extend(ar_read(path))
            elif os.path.isfile(path):
                members.append((os.path.basename(path), read(path)))

        objects = [self.args[i] for i in self.objects]

        for n, i in enumerate(self.sources):
            obj = os.path.join(self.scratch, 'obj', f'{os.getpid()}.{n}.o')
            args = [a for a in self.one(i) if a not in SHARED and a not in objects] + ['-c', '-o', obj]

            os.makedirs(os.path.dirname(obj), exist_ok=True)

            if rc := Wrapper(args, self.root, self.keep).compile():
                return rc

            members.append((os.path.basename(self.args[i]) + '.o', read(obj)))

        out = self.out or 'a.out'

        ar_write(out, members)

        # for -l: lib<name>.so.1.2 is lib<name>.a
        name = os.path.basename(out)

        if name.startswith('lib') and is_shared_name(name):
            link = os.path.join(self.scratch, 'lib', name[:name.index('.')] + '.a')

            os.makedirs(os.path.dirname(link), exist_ok=True)

            if os.path.lexists(link):
                os.unlink(link)

            os.symlink(os.path.realpath(out), link)

        return 0

    # links

    def alias(self, path):
        # ftlc takes an archive by its .a name only
        link = os.path.join(self.scratch, 'so', hashlib.sha1(os.path.realpath(path).encode()).hexdigest() + '.a')

        os.makedirs(os.path.dirname(link), exist_ok=True)

        try:
            os.symlink(os.path.realpath(path), link)
        except FileExistsError:
            pass

        return link

    def library_path(self, i):
        # the archive -l finds
        a = self.args[i]
        name = self.args[i + 1] if a == '-l' else a[2:]

        for d in self.lib_dirs:
            path = os.path.join(d, name[1:] if name.startswith(':') else f'lib{name}.a')

            if os.path.isfile(path):
                return path

    def archives(self):
        # what the link reads as archives: those named, and those -l finds
        for i in self.objects:
            if is_archive(self.args[i]):
                yield self.args[i]

        for i in self.libs:
            if path := self.library_path(i):
                yield path

    def assembly(self):
        # members made from assembly files, as objects of their own
        have = set(hashlib.sha1(read(self.args[i])).hexdigest() for i in self.objects if os.path.isfile(self.args[i]) and not is_archive(self.args[i]))
        res = []

        for path in self.archives():
            for name, body in ar_read(path):
                if ASSEMBLY in body:
                    key = hashlib.sha1(body).hexdigest()

                    if key not in have:
                        have.add(key)
                        res.append(os.path.join(self.scratch, 'asm', key + '.o'))

                        if not os.path.isfile(res[-1]):
                            write(res[-1], body)

        return res

    def defines(self, name):
        for i in self.objects:
            if os.path.isfile(self.args[i]) and not is_archive(self.args[i]):
                if name in unit_defs(read(self.args[i])):
                    return True

        for path in self.archives():
            for _, body in ar_read(path):
                if name in unit_defs(body):
                    return True

    def autoconf(self):
        # the function AC_CHECK_LIB or AC_CHECK_FUNC asks about, if the objects of this link define it
        if len(self.sources) != 1 or self.args[self.sources[0]] == '-':
            return

        try:
            text = read(self.args[self.sources[0]]).decode(errors='replace')
        except OSError:
            return

        if AUTOCONF not in text:
            return

        if m := re.search(r'^char (\w+) \((?:void)?\);', text, re.MULTILINE):
            if re.search(rf'\breturn {m.group(1)} \(\);', text) and self.defines(m.group(1)):
                return m.group(1)

    def is_library_arg(self, i):
        if i in self.libs or (i - 1 in self.libs and self.args[i - 1] == '-l'):
            return True

        return i in self.objects and is_archive(self.args[i])

    def libraries_first(self):
        # the libraries before the first source or object, everything else where it was
        first = min(self.sources + self.objects, default=len(self.args))
        libs = [a for i, a in enumerate(self.args) if self.is_library_arg(i)]
        head = [a for i, a in enumerate(self.args) if i < first and not self.is_library_arg(i)]
        tail = [a for i, a in enumerate(self.args) if i >= first and not self.is_library_arg(i)]

        return head + libs + tail

    def link(self):
        if name := self.autoconf():
            # the libraries have it: say so without the program that asks
            stub = os.path.join(self.scratch, 'conf', f'{os.getpid()}.c')

            write(stub, b'int main(void) { return 0; }\n')

            return self.ftlc([stub, '-o', self.out or 'a.out'])[0]

        args = list(self.args)

        for i in self.objects:
            if not args[i].endswith(OBJECTS):
                args[i] = self.alias(args[i])

        libs = os.path.join(self.scratch, 'lib')

        if os.path.isdir(libs):
            args += ['-L', libs]

        self.parse(args)
        self.parse(self.libraries_first())

        # with a source on the command line ftlc takes every member of every archive
        if not self.sources:
            return self.ftlc(self.args + self.assembly())[0]

        return self.ftlc(self.args)[0]

    def main(self):
        if PLAIN.intersection(self.args) or not (self.sources or self.objects):
            return self.ftlc(self.args)[0]

        if '-c' in self.args:
            return self.compile()

        if self.is_library():
            return self.library()

        return self.link()


if __name__ == '__main__':
    sys.exit(Wrapper(sys.argv[1:], os.environ.get('FTLCC_ROOT'), os.environ.get('FTLCC_KEEP')).main())
