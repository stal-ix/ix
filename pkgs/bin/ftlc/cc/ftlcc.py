#!/usr/bin/env python3

# cc for an ix build, on top of ftlc.
#
# An object written by ftlc -c is not machine code. It holds the text of its
# one source file, and the absolute path and a hash of every header that file
# read. At the link ftlc reads those headers again and stops if one is gone or
# changed. In ix a library is linked by its users, long after its build
# directory is gone.
#
# So in the build of a library (FTLCC_KEEP is set) every object is compiled
# twice: once as the build asks, then again from a copy of its source and
# headers under FTLCC_KEEP, laid out as they were in the build directory. The
# object that stays names only files that stay.
#
# Preprocessing first (ftlc -E, then ftlc -c of the text) would need no copy,
# but ftlc links by compiling all units as one program, and it expects what
# they share to come from shared header files: C++ templates that every unit
# carries in its own text fail to link.
#
# Everything else goes to ftlc as is.

import os
import sys
import shutil
import filecmp
import subprocess

# the options that take the next argument: takes_value in ftlc's src/driver/main.cpp
VALUE = frozenset([
    '-o', '-x', '-I', '-j', '-l', '-L', '-MF', '-MT', '-MQ', '-isystem', '-iquote', '-idirafter',
    '-D', '-U', '-include', '--color', '--colour', '-Xlinker', '-Xassembler', '--param', '--pgo-train',
])

# the ones whose argument is a file or a directory ftlc reads
PATHS = ('-I', '-iquote', '-isystem', '-idirafter', '-include')

# not a compile to an object
PLAIN = frozenset(['-E', '-S', '-M', '-MM', '-fsyntax-only', '--fix', '--fix-dry-run'])

OBJECTS = ('.o', '.a', '.obj', '.lo')

UNIT = b'ftlc-unit 1\n'


def under(path, root):
    return path == root or path.startswith(root + '/')


class Wrapper:
    def __init__(self, args, root, keep):
        self.args = args
        self.root = os.path.realpath(root)
        self.keep = keep
        self.out = None
        self.sources = []
        self.stdin = None

        skip = False

        for i, a in enumerate(args):
            if skip:
                skip = False
            elif a in VALUE:
                skip = True

                if a == '-o' and i + 1 < len(args):
                    self.out = args[i + 1]
            elif a.startswith('-o') and len(a) > 2:
                self.out = a[2:]
            elif a == '-' or not a.startswith('-'):
                if not a.endswith(OBJECTS):
                    self.sources.append(i)

    def kept(self, path):
        # where a file of the build directory is kept; other files stay where they are
        path = os.path.realpath(path)

        if under(path, self.root):
            return self.keep + path

        return path

    def copy(self, path):
        if not under(os.path.realpath(path), self.root):
            return

        to = self.kept(path)

        if os.path.isfile(to) and filecmp.cmp(path, to, shallow=False):
            return

        if os.path.isfile(to):
            print(f'ftlcc: {path} changed between two compiles, objects compiled with the old one will not link', file=sys.stderr)

        os.makedirs(os.path.dirname(to), exist_ok=True)
        shutil.copyfile(path, to)

    def run(self, args):
        return subprocess.run(['ftlc'] + args, input=self.stdin).returncode

    def object(self, source):
        if self.out:
            return self.out

        return os.path.splitext(os.path.basename(self.args[source]))[0] + '.o'

    def headers(self, obj):
        # the unit is plain text in the object: records of a key, a length and that many bytes
        with open(obj, 'rb') as f:
            data = f.read()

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

            if key == b'header':
                # a hash, then the path
                yield value.partition(b' ')[2].decode()
            elif key == b'source':
                return

    def again(self, source):
        # the command for one source, with what is in the build directory taken from the copy
        res = []
        skip = False

        for i, a in enumerate(self.args):
            if skip:
                skip = False
            elif a in ('-o', '-MF', '-MT', '-MQ'):
                skip = True
            elif a.startswith('-o') and len(a) > 2:
                pass
            elif a.startswith('-M'):
                pass
            elif a.startswith('-Wp,') and ',-M' in a:
                pass
            elif i in self.sources:
                if i == source:
                    res.append(a if a == '-' else self.kept(a))
            elif i > 0 and self.args[i - 1] in PATHS:
                res.append(self.kept(a))
            elif a.startswith(PATHS) and a not in PATHS:
                opt = next(p for p in PATHS if a.startswith(p))

                res.append(opt + self.kept(a[len(opt):]))
            else:
                res.append(a)

        return res + ['-o', self.object(source)]

    def compile(self):
        if '-' in (self.args[i] for i in self.sources):
            self.stdin = sys.stdin.buffer.read()

        # as asked: the objects, the dependency files, the diagnostics
        if rc := self.run(self.args):
            return rc

        for source in self.sources:
            if self.args[source] != '-':
                self.copy(self.args[source])

            for header in self.headers(self.object(source)):
                if os.path.isfile(header):
                    self.copy(header)

            if rc := self.run(self.again(source)):
                print(f'ftlcc: can not compile {self.args[source]} from {self.keep}', file=sys.stderr)

                return rc

        return 0


def main():
    args = sys.argv[1:]
    root = os.environ.get('FTLCC_ROOT')
    keep = os.environ.get('FTLCC_KEEP')

    if root and keep and '-c' in args and not PLAIN.intersection(args):
        sys.exit(Wrapper(args, root, keep).compile())

    os.execvp('ftlc', ['ftlc'] + args)


main()
