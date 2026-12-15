{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
fdupes
{% endblock %}

{% block version %}
2.5.2
{% endblock %}

{% block fetch %}
https://github.com/adrianlopezroche/fdupes/archive/refs/tags/v{{self.version().strip()}}.tar.gz
7a18b7dc505d5a67f95b33249f639c1c925d83a77eb85a1ff1d006ad6f2dd9bc
{% endblock %}

{% block bld_libs %}
lib/c
lib/curses
lib/pcre/2
lib/sqlite/3
{% endblock %}
