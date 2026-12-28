{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
mtools
{% endblock %}

{% block version %}
4.0.51
{% endblock %}

{% block fetch %}
http://ftp.gnu.org/gnu/mtools/mtools-{{self.version().strip()}}.tar.lz
b2ff1befd2b4635b6ff65dd658d83f70329394708c01369399aee3d65c19e611
{% endblock %}

{% block bld_libs %}
lib/c
lib/kernel
{% endblock %}
