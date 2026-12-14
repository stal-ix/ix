{% extends '//die/c/make.sh' %}

{% block pkg_name %}
wvkbd
{% endblock %}

{% block version %}
0.21.1
{% endblock %}

{% block fetch %}
https://github.com/jjsullivan5196/wvkbd/archive/refs/tags/v{{self.version().strip()}}.tar.gz
b49506ef1f03247bbd62347c4a50c9312ac1205f1015dd0babbcaaac37ed5c12
{% endblock %}

{% block bld_libs %}
lib/c
lib/pango
lib/cairo
lib/kernel
lib/wayland
lib/xkb/common
{% endblock %}

{% block bld_tool %}
bld/wayland
bld/pkg/config
{% endblock %}
