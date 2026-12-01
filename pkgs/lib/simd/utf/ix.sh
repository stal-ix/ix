{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
simdutf
{% endblock %}

{% block version %}
9.5.1
{% endblock %}

{% block fetch %}
https://github.com/simdutf/simdutf/archive/refs/tags/v{{self.version().strip()}}.tar.gz
c04207d091ad016f2b770f54b27987b9180e4dc303e758b990e7573d28eefa0d
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}
