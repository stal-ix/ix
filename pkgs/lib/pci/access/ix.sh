{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
libpciaccess
{% endblock %}

{% block version %}
0.19.1
{% endblock %}

{% block fetch %}
https://gitlab.freedesktop.org/xorg/lib/libpciaccess/-/archive/libpciaccess-{{self.version().strip()}}/libpciaccess-libpciaccess-{{self.version().strip()}}.tar.bz2
9e419bae31be14df80ec8d7bd0550cd6a1e8f9b62fe529cc8e38e65984cf4610
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_libs %}
lib/kernel
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}

{% block meson_flags %}
zlib=disabled
{% endblock %}
