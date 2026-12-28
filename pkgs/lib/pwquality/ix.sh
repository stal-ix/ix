{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
libpwquality
{% endblock %}

{% block version %}
1.5.0
{% endblock %}

{% block fetch %}
https://github.com/libpwquality/libpwquality/releases/download/libpwquality-{{self.version().strip()}}/libpwquality-{{self.version().strip()}}.tar.bz2
d6919e7407be27828e3f1606c308562c2aa2497a33c156864056072b3d009d62
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block configure_flags %}
--disable-cracklib-check
--disable-nls
--disable-pam
--disable-python-bindings
{% endblock %}
