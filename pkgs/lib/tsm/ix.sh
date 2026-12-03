{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
libtsm
{% endblock %}

{% block version %}
4.8.1
{% endblock %}

{% block fetch %}
https://github.com/kmscon/libtsm/archive/refs/tags/v{{self.version().strip()}}.tar.gz
575e5da39c7fb90f6f40f4978cd4405e973401edac98160524fcb810ee82719c
{% endblock %}

{% block lib_deps %}
lib/c
lib/xkb/common
{% endblock %}

{% block cpp_defines %}
static_assert=_Static_assert
{% endblock %}
