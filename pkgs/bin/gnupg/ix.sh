{% extends 't/ix.sh' %}

{% block pkg_name %}
gnupg
{% endblock %}

{% block version %}
2.5.25
{% endblock %}

{% block fetch %}
https://www.gnupg.org/ftp/gcrypt/gnupg/gnupg-{{self.version().strip()}}.tar.bz2
cb92f9dd4815d2206682a0eb93e9dec884cf9bcead374ae6a7ca91df9f250091
{% endblock %}
