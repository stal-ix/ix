{% extends '//die/c/make.sh' %}

{% block version %}
2.63
{% endblock %}

{% block pkg_name %}
uasm
{% endblock %}

{% block fetch %}
https://github.com/Terraspace/UASM/archive/refs/tags/v{{self.version().strip()}}.tar.gz
d903c304df2aac224243d204c5a956bcac93e4c1d3fa6668e8e2862d75079083
{% endblock %}

{% block bld_libs %}
lib/c
lib/c++
{% endblock %}

{% block make_flags %}
-f Makefile_Linux.mak
CC=clang
{% endblock %}

{% block build_flags %}
shut_up
{% endblock %}

{% block cpp_defines %}
inline=
{% endblock %}

{% block c_flags %}
-Wno-incompatible-pointer-types
-Wno-incompatible-function-pointer-types
{% endblock %}

{% block install %}
mkdir ${out}/bin
cp GccUnixR/uasm ${out}/bin/
{% endblock %}
