{% extends '//die/c/gnome.sh' %}

{% block pkg_name %}
gtksourceview
{% endblock %}

{% block version %}
5.22.1
{% endblock %}

{% block fetch %}
https://gitlab.gnome.org/GNOME/gtksourceview/-/archive/{{self.version().strip()}}/gtksourceview-{{self.version().strip()}}.tar.bz2
7c56167344523f08d34c8e18a8c03e2643b1cca6ade35ea1a40ac75664110938
{% endblock %}

{% block lib_deps %}
lib/c
lib/glib
lib/xml/2
lib/gtk/4
lib/pcre/2
lib/fribidi
{% endblock %}

{% block bld_tool %}
{{super()}}
bin/xml/lint
{% endblock %}
