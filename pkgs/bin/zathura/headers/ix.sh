{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
zathura
{% endblock %}

{% block version %}
2026.12.22
{% endblock %}

{% block fetch %}
https://github.com/pwmt/zathura/archive/refs/tags/{{self.version().strip()}}.tar.gz
97f90ffc2ff4e867dc1ec74998f008ccc4cf005cc3fa798a5471a80bd4e40f90
{% endblock %}

{% block bld_libs %}
lib/c
lib/glib
lib/gtk/4
lib/cairo
lib/girara
lib/json/glib
lib/magic
lib/sqlite/3
lib/xxhash
{% endblock %}

{% block bld_tool %}
bld/glib
bld/gettext
{% endblock %}

{% block meson_tool %}
bld/meson/6
{% endblock %}

{% block build_flags %}
wrap_cc
wrap_rdynamic
{% endblock %}

{% block patch %}
sed -e 's|.*export_dynamic.*||' -i meson.build
{% endblock %}
