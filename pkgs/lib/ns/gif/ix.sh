{% extends '//die/c/make.sh' %}

{% block pkg_name %}
libnsgif
{% endblock %}

{% block version %}
1.0.1
{% endblock %}

{% block fetch %}
https://download.netsurf-browser.org/libs/releases/libnsgif-{{self.version().strip()}}-src.tar.gz
7a6a8451e2b48a13fce2d11c074821808f75f62cd1a99b0fb7cd7394966725e3
{% endblock %}

{% block bld_tool %}
bin/netsurf/buildsystem
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block make_flags %}
NSSHARED=${NSBS}
COMPONENT_TYPE=lib-static
INCLUDEDIR=include
LIBDIR=lib
{% endblock %}
