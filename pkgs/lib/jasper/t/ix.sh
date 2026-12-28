{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
jasper
{% endblock %}

{% block version %}
4.3.0
{% endblock %}

{% block fetch %}
https://github.com/jasper-software/jasper/archive/refs/tags/version-{{self.version().strip()}}.tar.gz
c76b4c08da4205476e3719a79540ac0408c35e5766121fa31041bcff4f05881b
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
