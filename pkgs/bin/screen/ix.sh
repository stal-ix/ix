{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
screen
{% endblock %}

{% block version %}
5.0.4
{% endblock %}

{% block fetch %}
https://ftp.gnu.org/gnu/screen/screen-{{self.version().strip()}}.tar.gz
8abd465f20e7f5e0eb506557bfdb8f9dea411667a34403aad20b6391c718aa21
{% endblock %}

{% block bld_libs %}
lib/c
{% if linux %}
lib/pam
lib/bsd/overlay
{% endif %}
lib/curses
{% endblock %}

{% block conf_ver %}
2/71
{% endblock %}

{% block c_flags %}
{# no select - no screen! #}
-Wno-implicit-function-declaration
{% endblock %}

{% block bld_tool %}
bld/texinfo
{% endblock %}

{% block configure_flags %}
--enable-pam
--enable-colors256
{% endblock %}
