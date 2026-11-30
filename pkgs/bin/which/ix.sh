{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
which
{% endblock %}

{% block version %}
2.26
{% endblock %}

{% block fetch %}
https://ftp.gnu.org/gnu/which/which-{{self.version().strip()}}.tar.gz
758dc7d6fb44b9a2812a2884cacc6d19227dd3258d165357381a752cfa94f4b2
{% endblock %}

{% block bld_libs %}
lib/c
lib/intl
{% endblock %}
