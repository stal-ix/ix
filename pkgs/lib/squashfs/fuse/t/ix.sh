{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
squashfuse
{% endblock %}

{% block version %}
0.6.6
{% endblock %}

{% block fetch %}
https://github.com/vasi/squashfuse/archive/refs/tags/{{self.version().strip()}}.tar.gz
73fee6f9e48ac99eab60edbfdcdf27cf39b253feb4e1772d6daeba69fd3fb082
{% endblock %}

{% block lib_deps %}
lib/c
lib/z
lib/xz
lib/lz4
lib/lzo
lib/zstd
{% endblock %}
