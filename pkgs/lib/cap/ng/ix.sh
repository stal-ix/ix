{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
libcap-ng
{% endblock %}

{% block version %}
1.0
{% endblock %}

{% block fetch %}
https://github.com/stevegrubb/libcap-ng/archive/refs/tags/v{{self.version().strip()}}.tar.gz
c6d1d1bff16023846300bf73b6b06339a1c0753a9c0557500bc3d71e7764f865
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_libs %}
lib/kernel
{% endblock %}

{% block bld_tool %}
bld/python
{% endblock %}

{% block patch %}
sed -i '/#include <sys\/cdefs.h>/d' utils/gcc-attributes.h
{% endblock %}
