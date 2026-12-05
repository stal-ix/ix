{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
kmscon
{% endblock %}

{% block version %}
10.1.3
{% endblock %}

{% block fetch %}
https://github.com/kmscon/kmscon/archive/refs/tags/v{{self.version().strip()}}.tar.gz
e4695251af0ea8584bcd9eb5e426ecdee4b2ef76fb826a9e39c56fc482021e9e
{% endblock %}

{% block bld_libs %}
lib/c
lib/drm
lib/tsm
lib/udev
lib/pango
lib/xkb/common
{% if opengl %}
lib/drivers/3d
{% endif %}
{% endblock %}

{% block modules %}
psf
pango
unifont
freetype
{% endblock %}

{% block meson_flags %}
tests=false
video_drm3d=disabled
renderer_gltex=disabled
{% for m in self.modules() | parse_list %}
font_{{m}}=enabled
{% endfor %}
{% endblock %}
