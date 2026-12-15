{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
capnproto
{% endblock %}

{% block version %}
1.6.1
{% endblock %}

{% block fetch %}
https://github.com/capnproto/capnproto/archive/refs/tags/v{{self.version().strip()}}.tar.gz
b293b30426b0cb7cf528a24c118ba484aaf9fbed887b723aded02ce4f369bfa2
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}

{% block bld_libs %}
lib/kernel
{% endblock %}
