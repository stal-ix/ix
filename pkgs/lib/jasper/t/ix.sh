{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
jasper
{% endblock %}

{% block version %}
4.3.1
{% endblock %}

{% block fetch %}
https://github.com/jasper-software/jasper/archive/refs/tags/version-{{self.version().strip()}}.tar.gz
7024ef478b3fab60895e949205d0461521383279c99a1217ab89cdadfec33d0d
{% endblock %}

{% block lib_deps %}
lib/c
lib/heif
lib/jpeg
{% endblock %}

{% block cmake_flags %}
JAS_CROSSCOMPILING=ON
JAS_STDC_VERSION=201112L
{% endblock %}
