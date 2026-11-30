{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
smenu
{% endblock %}

{% block version %}
1.6.0
{% endblock %}

{% block fetch %}
https://github.com/p-gen/smenu/archive/refs/tags/v{{self.version().strip()}}.tar.gz
88a9679281ddfb17f4e0eeff965d7c921e5ce28d7814361a893c63dbbf789011
{% endblock %}

{% block conf_ver %}2/73{% endblock %}

{% block bld_libs %}
lib/c
lib/curses
{% endblock %}
