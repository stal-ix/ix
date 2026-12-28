{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
nvtop
{% endblock %}

{% block version %}
4.0.0
{% endblock %}

{% block fetch %}
https://github.com/Syllo/nvtop/archive/refs/tags/{{self.version().strip()}}.tar.gz
768d0f8f0d60c01cff8bdc78d5913f3be2e0fb0ecaa65aab7386307d8def3bff
{% endblock %}

{% block bld_libs %}
lib/c
lib/drm
lib/udev
lib/curses
{% endblock %}
