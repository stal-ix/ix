{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
simdutf
{% endblock %}

{% block version %}
9.6.0
{% endblock %}

{% block fetch %}
https://github.com/simdutf/simdutf/archive/refs/tags/v{{self.version().strip()}}.tar.gz
ed3d1a58a617bd377ee146bc55aed914cd87c6cecfffa2304ba34717199ca276
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}
