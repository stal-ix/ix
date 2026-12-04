{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
libsrtp
{% endblock %}

{% block version %}
2.8.3
{% endblock %}

{% block fetch %}
https://github.com/cisco/libsrtp/archive/refs/tags/v{{self.version().strip()}}.tar.gz
dd658603493bfca0c66acee174c9655083a267f56f69d92a9d931300eb21b059
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
