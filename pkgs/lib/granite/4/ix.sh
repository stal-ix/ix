{% extends '//die/vala/meson.sh' %}

{% block pkg_name %}
granite
{% endblock %}

{% block version %}
7.9.0
{% endblock %}

{% block fetch %}
https://github.com/elementary/granite/archive/refs/tags/{{self.version().strip()}}.tar.gz
7568ca7b9f8954c80ee84754fb45b3676ad0bb8eab9c15c8d1aa428fa731f70b
{% endblock %}

{% block lib_deps %}
lib/c
lib/gee
lib/gtk/4
{% endblock %}

{% block bld_data %}
lib/gee/gir
lib/glib/gir
lib/gtk/4/gir
lib/pango/gir
lib/graphene/gir
lib/harfbuzz/gir
lib/gdk/pixbuf/gir
{% endblock %}

{% block bld_tool %}
bin/sassc
bld/gnome
{% endblock %}
