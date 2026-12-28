{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
tomlplusplus
{% endblock %}

{% block version %}
3.5.2
{% endblock %}

{% block fetch %}
https://github.com/marzer/tomlplusplus/archive/refs/tags/v{{self.version().strip()}}.tar.gz
d1fda591467cdf06f61ccf977cafca726c23a383445cbf3c41c1ba2457d6af17
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/shim/fake/pkg(pkg_name=tomlplusplus,pkg_ver=3.4.0)
{% endblock %}
