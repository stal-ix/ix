{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
unshield
{% endblock %}

{% block version %}
1.7.0
{% endblock %}

{% block fetch %}
https://github.com/twogood/unshield/archive/refs/tags/{{self.version().strip()}}.tar.gz
50add1dd2a8889ff14fd56c2669e3ae3c7e51a10be64dfd086f375eae20600d2
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/openssl
{% endblock %}

{% block cmake_flags %}
BUILD_STATIC=ON
{% endblock %}
