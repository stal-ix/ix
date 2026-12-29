{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
fcft
{% endblock %}

{% block version %}
3.4.1
{% endblock %}

{% block fetch %}
https://codeberg.org/dnkl/fcft/archive/{{self.version().strip()}}.tar.gz
fa3cb16c3e089f6fb2aa014d559a6af8e120651a5f25f48db3a73cbb1dd61bf8
{% endblock %}

{% block lib_deps %}
lib/c
lib/tllist
lib/pixman
lib/freetype
lib/harfbuzz
lib/utf8/proc
lib/fontconfig
{% endblock %}

{% block bld_tool %}
bin/scdoc
{% endblock %}

{% block meson_flags %}
svg-backend=nanosvg
{% endblock %}

{% block c_rename_symbol %}
# foot also exports these generated tables when statically linked
srgb_decode_8_to_16_table
srgb_decode_8_to_8_table
{% endblock %}
