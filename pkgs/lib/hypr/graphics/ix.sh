{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
hyprgraphics
{% endblock %}

{% block version %}
0.9.0
{% endblock %}

{% block fetch %}
https://github.com/hyprwm/hyprgraphics/archive/refs/tags/v{{self.version().strip()}}.tar.gz
3767a6679f36b4c2ae5dacf42cf1f4d0cf9ba43752990ea15729461d141b9641
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/jxl
lib/gif
lib/jpeg
lib/webp
lib/spng
lib/magic
lib/cairo
lib/pixman
lib/drm
lib/pango
lib/opengl
lib/hypr/utils
lib/hypr/rsvg
{% endblock %}

{% block build_flags %}
shut_up
{% endblock %}

{% block bld_tool %}
bld/prepend
{% endblock %}

{% block patch %}
prepend src/color/Color.cpp << EOF
#include <algorithm>
EOF
{% endblock %}
