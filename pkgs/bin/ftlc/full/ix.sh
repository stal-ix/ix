{% extends '//die/hub.sh' %}

{# ftlc as a c_compiler: ix build <package> --c_compiler=bin/ftlc/full
   ftlc compiles and links. An ftlc object is an ELF file and an archive of
   them is an archive: ar, nm and ranlib are the plain ones. Not the default
   compiler's: its env puts clang's own headers on the include path. #}

{% block ind_deps %}
bin/ftlc/env
{% endblock %}

{% block run_deps %}
bin/ftlc
bin/ftlc/cc
bld/python
bin/ar
{% endblock %}
