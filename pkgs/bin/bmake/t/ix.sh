{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
bmake
{% endblock %}

{% block version %}
20261221
{% endblock %}

{% block fetch %}
https://www.crufty.net/ftp/pub/sjg/bmake-{{self.version().strip()}}.tar.gz
3301026c2f53ae5546d2fb6eb1edc01237c6513d30aaa61e3ba263a65ca665da
{% endblock %}

{% block bld_libs %}
lib/c
{% endblock %}
