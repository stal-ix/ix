{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
simdjson
{% endblock %}

{% block version %}
5.6.1
{% endblock %}

{% block fetch %}
https://github.com/simdjson/simdjson/archive/refs/tags/v{{self.version().strip()}}.tar.gz
376812f4f80689f085514720f69196fb22a8db839eb64e77c6b8f1e5bd63e742
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}
