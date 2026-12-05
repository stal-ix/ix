{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
libdwarf
{% endblock %}

{% block version %}
2.3.4
{% endblock %}

{% block fetch %}
https://www.prevanders.net/libdwarf-{{self.version().strip()}}.tar.xz
099e338ee44e4e34817c8ecce5a88c591dc03a60abeb86f9180f0b89357821a8
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}
