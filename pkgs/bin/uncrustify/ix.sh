{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
uncrustify
{% endblock %}

{% block version %}
0.84.0
{% endblock %}

{% block fetch %}
https://github.com/uncrustify/uncrustify/archive/refs/tags/uncrustify-{{self.version().strip()}}.tar.gz
598d8a47b2d4e162e8466d61dccfd62f72a9f3a74e58318bfc99b1d187d13733
{% endblock %}

{% block bld_libs %}
lib/c
lib/c++
{% endblock %}

{% block bld_tool %}
bld/python
{% endblock %}
