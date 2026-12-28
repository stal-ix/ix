{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
zsh
{% endblock %}

{% block version %}
5.9.3
{% endblock %}

{% block fetch %}
https://www.zsh.org/pub/zsh-{{self.version().strip()}}.tar.xz
460a07591097aab196da8befad6941e9495bd8412d1470e2fc3fac6b74d40c26
{% endblock %}

{% block bld_libs %}
lib/c
{% if linux %}
lib/cap
lib/pam
{% endif %}
lib/curses
{% endblock %}

{% block configure_flags %}
--with-tcsetpgrp
{% endblock %}
