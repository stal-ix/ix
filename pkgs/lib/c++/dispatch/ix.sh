{% extends '//die/hub.sh' %}

{% block lib_deps %}
{% if c_compiler == 'bin/ftlc/full' %}
{# FTLC gives every program its own C++ library, and links nothing it did not compile #}
{% else %}
lib/c++/{{libcplpl_ver or ('wasi' if wasi else '19/patched')}}
{% endif %}
{% endblock %}
