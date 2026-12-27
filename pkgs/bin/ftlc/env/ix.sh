{% extends '//die/env.sh' %}

{% block env %}
{% if not native %}
{{ix.error('bin/ftlc/full: an ftlc that runs on the host writes programs for the host only')}}
{% endif %}
setup_compiler() {
export CC=cc
export CXX=c++
# ftlc is its own linker; libtool wants a name
export LD=cc

# objects are compiled from a copy of their source and headers, see ftlcc;
# a library keeps the copy: ${out} is <store>/<uid>-<kind>-<name>
K=${tmp}/ftl
N=${out##*/}

case ${N#*-} in
    lib-*) K=${out}/ftl ;;
esac

cat << EOF > cc
#!$(which sh)
export PATH=${PATH}
export FTLCC_ROOT=${tmp}
export FTLCC_KEEP=${K}
exec ftlcc ${CTRFLAGS} "\${@}" ${CONLYFLAGS} ${LDFLAGS} ${CPPFLAGS} ${CFLAGS}
EOF

cat << EOF > c++
#!$(which sh)
export PATH=${PATH}
export FTLCC_ROOT=${tmp}
export FTLCC_KEEP=${K}
exec ftlcc ${CTRFLAGS} "\${@}" ${CXXFLAGS} ${LDFLAGS} ${CPPFLAGS} ${CFLAGS}
EOF

cat << EOF > preproc
#!$(which sh)
export PATH=${PATH}
exec ftlc -E "\${@}" ${CPPFLAGS} ${CFLAGS}
EOF

chmod +x cc c++ preproc
}

setup_ar() {
    export AR=ar
    export NM=nm
    export RANLIB=ranlib
    export STRIP=strip

    ln -s "$(which ar)" ar
    ln -s "$(which nm)" nm
    ln -s "$(which ranlib)" ranlib
}
{% endblock %}
