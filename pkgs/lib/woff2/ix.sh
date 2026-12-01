{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
woff2
{% endblock %}

{% block version %}
1.0.3
{% endblock %}

{% block fetch %}
https://github.com/google/woff2/archive/refs/tags/v{{self.version().strip()}}.tar.gz
d57762026a77a83f85f6fac7b73fbf431e3258305cdfd8497447bad5b36f36c3
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/brotli
{% endblock %}
