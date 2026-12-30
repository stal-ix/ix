{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
unshield
{% endblock %}

{% block version %}
1.8.0
{% endblock %}

{% block fetch %}
https://github.com/twogood/unshield/archive/refs/tags/{{self.version().strip()}}.tar.gz
09de2a5ce990ea3df2f654e40c01420d043a5fab1c41abda0098d238b244c22b
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/openssl
{% endblock %}

{% block cmake_flags %}
BUILD_STATIC=ON
{% endblock %}
