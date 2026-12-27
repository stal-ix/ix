{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
libnvme
{% endblock %}

{% block version %}
1.17.1
{% endblock %}

{% block fetch %}
https://github.com/linux-nvme/libnvme/archive/refs/tags/v{{self.version().strip()}}.tar.gz
4e935f8d23df7f4a77eec1d84b200ea862c051fc08c6981316d73b882e9689c2
{% endblock %}

{% block lib_deps %}
lib/c
lib/dbus
lib/uring
lib/json/c
lib/openssl
lib/key/utils
lib/linux/util
{% endblock %}

{% block bld_tool %}
bld/bash
{% endblock %}

{% block cpp_defines %}
SCOPE_DELIMITER=\\'%\\'
{% endblock %}
