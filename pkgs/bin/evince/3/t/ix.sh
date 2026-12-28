{% extends '//die/c/gnome.sh' %}

{% block pkg_name %}
evince
{% endblock %}

{% block version %}
48.7
{% endblock %}

{% block fetch %}
https://download.gnome.org/sources/evince/48/evince-{{self.version().strip()}}.tar.xz
a8f2a33fd417a9def45373ed2254a3129c702731115682471b457da047b6b830
{% endblock %}

{% block modules %}
comics
djvu
pdf
ps
tiff
{% endblock %}

{% block meson_flags %}
ps=enabled
gtk_doc=false
user_doc=false
nautilus=false
previewer=false
thumbnailer=false
introspection=false
{% endblock %}

{% block build_flags %}
{{super()}}
shut_up
wrap_cc
{% endblock %}
