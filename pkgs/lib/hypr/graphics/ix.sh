{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
hyprgraphics
{% endblock %}

{% block version %}
0.8.0
{% endblock %}

{% block fetch %}
https://github.com/hyprwm/hyprgraphics/archive/refs/tags/v{{self.version().strip()}}.tar.gz
5e460b1d9750b5345d4a8510bcbe91c89d30489c7f8ca29787a980d88874cd91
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
