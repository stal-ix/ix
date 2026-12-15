{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
curl
{% endblock %}

{% block version %}
8.24.0
{% endblock %}

{% block fetch %}
https://github.com/curl/curl/archive/refs/tags/curl-{{self.version().strip().replace('.', '_')}}.tar.gz
889729e3d720d3d50aecc11a7f28ad9a84d7eb32fa548e78f212640ac47f4932
{% endblock %}

{% block bld_tool %}
bld/auto
{% endblock %}

{% block conf_ver %}2/71{% endblock %}

{% block configure_flags %}
{% if linux %}
--with-random="/dev/urandom"
{% endif %}
{% if darwin %}
--disable-ldap
{% endif %}
{% endblock %}
