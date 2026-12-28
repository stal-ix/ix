{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
qpdf
{% endblock %}

{% block version %}
12.4.4
{% endblock %}

{% block fetch %}
https://github.com/qpdf/qpdf/archive/refs/tags/v{{self.version().strip()}}.tar.gz
31986cd56d18568373f89e7970d1836333c0077e1d55f8923e15181b9c3969b5
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/jpeg
lib/gnutls
{% endblock %}

{% block bld_tool %}
bld/perl
{% endblock %}

{% block cmake_flags %}
WERROR=OFF
{% endblock %}
