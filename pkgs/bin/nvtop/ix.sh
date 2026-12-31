{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
nvtop
{% endblock %}

{% block version %}
4.1.0
{% endblock %}

{% block fetch %}
https://github.com/Syllo/nvtop/archive/refs/tags/{{self.version().strip()}}.tar.gz
22e935192aefc14bac6ddd7ab618fa0a91e99bb7d87071a55983d417cf977a14
{% endblock %}

{% block bld_libs %}
lib/c
lib/drm
lib/udev
lib/curses
{% endblock %}
