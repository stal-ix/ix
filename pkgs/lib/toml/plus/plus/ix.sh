{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
tomlplusplus
{% endblock %}

{% block version %}
3.5.3
{% endblock %}

{% block fetch %}
https://github.com/marzer/tomlplusplus/archive/refs/tags/v{{self.version().strip()}}.tar.gz
0ba539d97d351fb66484f8331ba5225706d4ec7060dfa544738efa2846675919
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/shim/fake/pkg(pkg_name=tomlplusplus,pkg_ver=3.4.0)
{% endblock %}
