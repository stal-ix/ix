{% extends '//die/c/make.sh' %}

{% block pkg_name %}
lz4
{% endblock %}

{% block version %}
1.12.0
{% endblock %}

{% block fetch %}
https://github.com/lz4/lz4/archive/refs/tags/v{{self.version().strip()}}.tar.gz
90da509d3f0e5d4c6457ab1046a32c986a8e0785ab899086df1cffbcc2220954
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
