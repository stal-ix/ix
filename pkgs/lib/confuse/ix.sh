{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
libconfuse
{% endblock %}

{% block version %}
3.5
{% endblock %}

{% block fetch %}
https://github.com/libconfuse/libconfuse/archive/refs/tags/v{{self.version().strip()}}.tar.gz
6215f997d002f4e07430dcefad96727ae4f39e876ce197bde5c7bda8928817ba
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_tool %}
bld/flex
bld/gettext
{% endblock %}
