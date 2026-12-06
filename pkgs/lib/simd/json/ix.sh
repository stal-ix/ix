{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
simdjson
{% endblock %}

{% block version %}
5.4.1
{% endblock %}

{% block fetch %}
https://github.com/simdjson/simdjson/archive/refs/tags/v{{self.version().strip()}}.tar.gz
69441a278d01f834d3af21b6298ed7943afebfd04053b3830d584b2c4149f646
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}
