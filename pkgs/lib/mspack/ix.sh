{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
libmspack
{% endblock %}

{% block version %}
0.12alpha
{% endblock %}

{% block fetch %}
https://www.cabextract.org.uk/libmspack/libmspack-{{self.version().strip()}}.tar.gz
1834d1079a6e8db9546fa95d3a1fc2cf676124a8a60bbdd7f30b2db4eb4ad683
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
