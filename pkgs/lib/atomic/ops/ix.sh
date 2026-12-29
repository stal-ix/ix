{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
libatomic_ops
{% endblock %}

{% block version %}
7.10.2
{% endblock %}

{% block fetch %}
https://github.com/ivmai/libatomic_ops/archive/refs/tags/v{{self.version().strip()}}.tar.gz
5882f1a3026cfdcdfcfc05ba4faf2e32b82faa923d963c77222b5056038ce47a
{% endblock %}

{% block lib_deps %}
lib/c/naked
{% endblock %}

{% block cmake_flags %}
enable_docs=OFF
{% endblock %}
