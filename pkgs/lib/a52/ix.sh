{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
a52dec
{% endblock %}

{% block version %}
0.8.2
{% endblock %}

{% block fetch %}
https://git.adelielinux.org/community/a52dec/-/archive/v{{self.version().strip()}}/a52dec-v{{self.version().strip()}}.tar.bz2
7f238c19ffeaac142d765dd1d3919c1ff771ae25ced63c63d062218be98f54c8
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_libs %}
lib/kernel
{% endblock %}
