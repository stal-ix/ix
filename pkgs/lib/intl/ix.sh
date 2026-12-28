{% extends '//die/hub.sh' %}

{% block lib_deps %}
{# gettext's libintl wants a port of gnulib to the libc; FTLC's has no locales to translate into #}
lib/intl/{{intl_ver or ('no' if c_compiler == 'bin/ftlc/full' else 'gnu')}}
{% endblock %}
