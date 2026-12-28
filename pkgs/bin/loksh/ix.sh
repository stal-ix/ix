{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
loksh
{% endblock %}

{% block version %}
8.0
{% endblock %}

{% block git_repo %}
https://github.com/dimkr/loksh
{% endblock %}

{% block git_branch %}
{{self.version().strip()}}
{% endblock %}

{% block git_sha %}
cb60fda6d105e501dc70a3956af591d029ac1354e316e84cfa29965a83f034ea
{% endblock %}

{% block lib_deps %}
lib/c
lib/curses
{% endblock %}

{% block patch %}
>subprojects/lolibc/reallocarray.c
{% endblock %}
