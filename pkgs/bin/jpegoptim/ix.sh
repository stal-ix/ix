{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
jpegoptim
{% endblock %}

{% block version %}
1.5.7
{% endblock %}

{% block fetch %}
https://github.com/tjko/jpegoptim/archive/refs/tags/v{{self.version().strip()}}.tar.gz
2a445c03ec6cd9d0b2474ae2db039ff0a54554ebcf44e69e41d86c3e821dae92
{% endblock %}

{% block bld_libs %}
lib/c
lib/jpeg
{% endblock %}

{% block cmake_flags %}
USE_MOZJPEG=0
{% endblock %}

{% block cpp_missing %}
${PWD}/getopt.h
{% endblock %}

{% block cpp_defines %}
__GNU_LIBRARY__=1
{% endblock %}

{% block install %}
mkdir ${out}/bin
cp ${tmp}/obj/jpegoptim ${out}/bin
{% endblock %}
