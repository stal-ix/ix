{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
lerc
{% endblock %}

{% block version %}
4.3.1
{% endblock %}

{% block fetch %}
https://github.com/Esri/lerc/archive/refs/tags/v{{self.version().strip()}}.tar.gz
38daedd29f8ad4648fe7176a5a0a846b6b9472d26ada08c626dde899cece0806
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}

{% block cpp_missing %}
limits.h
{% endblock %}
