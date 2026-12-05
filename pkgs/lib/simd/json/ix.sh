{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
simdjson
{% endblock %}

{% block version %}
5.4.0
{% endblock %}

{% block fetch %}
https://github.com/simdjson/simdjson/archive/refs/tags/v{{self.version().strip()}}.tar.gz
718fafd0e1f32e8be1a613b587924f6f2f1dfba172df55b0a2b2373b65817223
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}
