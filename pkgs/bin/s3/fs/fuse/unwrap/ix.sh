{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
s3fs-fuse
{% endblock %}

{% block version %}
1.98
{% endblock %}

{% block fetch %}
https://github.com/s3fs-fuse/s3fs-fuse/archive/refs/tags/v{{self.version().strip()}}.tar.gz
47f8f71a3622346fbaa06e6f166cd8d4caa79c7d3b9d57a64876f0d07e2a7741
{% endblock %}

{% block bld_libs %}
lib/c
lib/c++
lib/curl
lib/xml/2
lib/fuse/3
{% endblock %}

{% block patch %}
sed -e 's|.*AC_CHECK.*dlopen.*||' \
    -i configure.ac
{% endblock %}
