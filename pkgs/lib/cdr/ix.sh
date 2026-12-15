{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
libcdr
{% endblock %}

{% block version %}
0.1.11
{% endblock %}

{% block fetch %}
https://dev-www.libreoffice.org/src/libcdr/libcdr-{{self.version().strip()}}.tar.xz
63943c9777deab7c67cb82d117e7d68f712239469bedf053e1baea96fd484b2d
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/icu
lib/boost
lib/lcms/2
lib/revenge
{% endblock %}

{% block configure_flags %}
--without-docs
--disable-werror
--disable-tests
{% endblock %}
