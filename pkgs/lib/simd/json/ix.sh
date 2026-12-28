{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
simdjson
{% endblock %}

{% block version %}
5.6.0
{% endblock %}

{% block fetch %}
https://github.com/simdjson/simdjson/archive/refs/tags/v{{self.version().strip()}}.tar.gz
c06a2f5a9d06affb1e6025203eb0b3fd7312ff7d69ab0cbd784cf1630a7b5c95
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}
