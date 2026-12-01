{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
dhcpcd
{% endblock %}

{% block version %}
10.5.3
{% endblock %}

{% block fetch %}
https://github.com/NetworkConfiguration/dhcpcd/archive/refs/tags/v{{self.version().strip()}}.tar.gz
b68bf57dc0cccf444ee1dca522a07f0547c5c78eca8649193a4cc490eac462d2
{% endblock %}

{% block bld_libs %}
lib/c
lib/kernel
{% endblock %}

{% block configure_flags %}
--dbdir=${out}/var/dhcpcd
--disable-privsep
{% endblock %}
