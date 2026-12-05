{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
pango
{% endblock %}

{% block version %}
1.58.3
{% endblock %}

{% block fetch %}
https://gitlab.gnome.org/GNOME/pango/-/archive/{{self.version().strip()}}/pango-{{self.version().strip()}}.tar.bz2
ca1da75b4bc6f94c7630776ee531b25cc5bec35e0a56137f6d385abfa5b1325e
{% endblock %}

{% block lib_deps %}
lib/c
lib/glib
lib/cairo
lib/fribidi
lib/freetype
lib/harfbuzz
lib/execinfo
lib/fontconfig
{% endblock %}

{% block build_flags %}
{% if darwin %}
# too much -Werrors
shut_up
{% endif %}
{% endblock %}

{% block bld_tool %}
bld/glib
{% endblock %}

{% block step_patch %}
{{super()}}
sed -e '/#include <hb-ft.h>/a #include <fontconfig/fcfreetype.h>' -i pango/pangofc-fontmap.c
{% endblock %}
