{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
gsl
{% endblock %}

{% block version %}
2.9
{% endblock %}

{% block fetch %}
https://ftp.gnu.org/gnu/gsl/gsl-{{self.version().strip()}}.tar.gz
9af74cd9f2dde82f36eb9bab12b6c56e408f2f635f56e0b117cb29ba6dd1b31e
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
