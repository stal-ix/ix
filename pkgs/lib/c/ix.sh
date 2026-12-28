{% extends '//die/hub.sh' %}

{% block lib_deps %}
{% if c_compiler == 'bin/ftlc/full' %}
{# FTLC gives every program its own libc, and links nothing it did not compile #}
{% elif linux and libc_lite %}
lib/musl/unwrap
{% else %}
{% if purec %}
{% if not libc %}
{{shit_happen()}}
{% endif %}
lib/{{purec}}
{% else %}
lib/dlfcn
lib/c/bare
{% endif %}
{% endif %}
{% endblock %}
