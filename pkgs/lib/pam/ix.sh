{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
linux-pam
{% endblock %}

{% block version %}
1.7.4
{% endblock %}

{% block fetch %}
https://github.com/linux-pam/linux-pam/archive/refs/tags/v{{self.version().strip()}}.tar.gz
5020001fda50a8af0de8a6e1a9b446d07d4488a3c4d3e4d3460d222548530ac6
{% endblock %}

{% block bld_tool %}
bld/flex
bld/byacc
bld/gettext
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_libs %}
lib/kernel
lib/build/muldefs
{% endblock %}

{% block meson_flags %}
vendordir=
{% endblock %}

{% block install %}
{{super()}}
cd ${out}/include
ln -s ../include security
{% endblock %}

{% block meson_strip_dirs %}
{% endblock %}

{% block build_flags %}
wrap_cc
wrap_rdynamic
{% endblock %}
