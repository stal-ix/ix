{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
fnott
{% endblock %}

{% block version %}
1.9.0
{% endblock %}

{% block fetch %}
https://codeberg.org/dnkl/fnott/archive/{{self.version().strip()}}.tar.gz
2921afc53fc12aafbe108bcd069e32fc3d4fc2950b25235bceeae27d985c7aa9
{% endblock %}

{% block bld_libs %}
lib/c
lib/png
lib/dbus
lib/kernel
lib/tllist
lib/fcft/3
lib/pixman
lib/wayland
lib/freetype
lib/fontconfig
{% endblock %}

{% block bld_tool %}
bin/scdoc
bld/wayland
{% endblock %}
