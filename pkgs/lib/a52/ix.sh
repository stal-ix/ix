{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
a52dec
{% endblock %}

{% block version %}
0.8.1
{% endblock %}

{% block fetch %}
https://git.adelielinux.org/community/a52dec/-/archive/v{{self.version().strip()}}/a52dec-v{{self.version().strip()}}.tar.bz2
7dd15d5c538b3d75ad35ce4c36c693ac8024c9b78786640597a66783294e945d
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_libs %}
lib/kernel
{% endblock %}
