{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
SwayNotificationCenter
{% endblock %}

{% block version %}
0.12.7
{% endblock %}

{% block fetch %}
https://github.com/ErikReider/SwayNotificationCenter/archive/refs/tags/v{{self.version().strip()}}.tar.gz
eb9bf1a6731815431faa4a1745242a6fb86db880bbae74c32daf58a787e22009
{% endblock %}

{% block patch %}
# Vala does not infer the Blueprint custom target's output directory.
sed -i "/'--target-glib=2.82',/a\\  '--gresourcesdir=' + join_paths(meson.project_build_root(), 'data')," src/meson.build
{% endblock %}

{% block lib_deps %}
lib/c
lib/gtk
lib/gee
lib/dbus
lib/glib
lib/adwaita
lib/notify
lib/granite
lib/json/glib
lib/gtk/layer/shell
{% endblock %}

{% block bld_data %}
lib/gee/gir
lib/glib/gir
lib/adwaita/vapi
lib/pango/gir
lib/graphene/gir
lib/harfbuzz/gir
lib/gdk/pixbuf/gir
lib/gi/repository/gir
lib/gtk/{{gtk_ver}}/gir
lib/granite/{{gtk_ver}}/gir
lib/gtk/layer/shell/{{gtk_ver}}/gir
{% endblock %}

{% block bld_tool %}
bin/vala
bin/sassc
bld/gnome
bld/blueprint/compiler
bin/scdoc
bld/wayland
{% endblock %}

{% block meson_flags %}
pulse-audio=false
{% endblock %}
