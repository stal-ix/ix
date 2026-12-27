{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
stunnel
{% endblock %}

{% block version %}
5.83
{% endblock %}

{% block fetch %}
https://www.stunnel.org/downloads/archive/5.x/stunnel-{{self.version().strip()}}.tar.gz
986a39247ba6531a2c5c460cd2f74beb15160e8f3ce452c37ba3622444701ff2
{% endblock %}

{% block bld_libs %}
lib/c
lib/kernel
lib/openssl
{% endblock %}
