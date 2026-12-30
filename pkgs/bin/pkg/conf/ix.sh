{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
pkgconf
{% endblock %}

{% block version %}
3.0.12
{% endblock %}

{% block fetch %}
https://github.com/pkgconf/pkgconf/archive/refs/tags/pkgconf-{{self.version().strip()}}.tar.gz
fb6ec2f65da3a58e855fecea88cf7ec337bb5eab190fb6c367758740aba89308
{% endblock %}

{% block bld_libs %}
lib/c
{% endblock %}
