{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
swappy
{% endblock %}

{% block version %}
1.9.0
{% endblock %}

{% block fetch %}
https://github.com/jtheoof/swappy/archive/refs/tags/v{{self.version().strip()}}.tar.gz
658bed837bd83b70f4b2b8d5ececac0fc8697a32acb3e686ee8bd095f506b13b
{% endblock %}

{% block bld_libs %}
lib/c
lib/glib
lib/pango
lib/cairo
lib/gtk/3
{% endblock %}

{% block bld_tool %}
bld/glib
bin/scdoc
bld/gettext
{% endblock %}
