{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
fontconfig
{% endblock %}

{% block version %}
2.19.0
{% endblock %}

{% block fetch %}
https://gitlab.freedesktop.org/fontconfig/fontconfig/-/archive/{{self.version().strip()}}/fontconfig-{{self.version().strip()}}.tar.bz2
9fe4b6893c600cae1e2e27feea8afd14a273f68f1a50c17db376a9314aeb2369
{% endblock %}

{% block bld_tool %}
bin/gperf
bld/python
bld/gettext
{% endblock %}

{% block lib_deps %}
lib/c
lib/expat
lib/json/c
{% endblock %}

{% block meson_tool %}
bld/meson/6
{% endblock %}

{% block meson_flags %}
cache-build=disabled
fontations=disabled
{% endblock %}

{% block step_patch %}
{{super()}}
sed -e "s|meson_version : '>= 1.11.0'|meson_version : '>= 1.6.1'|" -i meson.build
{% endblock %}
