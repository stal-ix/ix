{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
gmime
{% endblock %}

{% block version %}
3.2.16
{% endblock %}

{% block fetch %}
https://github.com/jstedfast/gmime/archive/refs/tags/{{self.version().strip()}}.tar.gz
73e75ce7b1364c995b3054b4cf2c37d05b49d5638593fdc305d435919d8bac0c
{% endblock %}

{% block conf_ver %}2/71{% endblock %}

{% block lib_deps %}
lib/c
lib/z
lib/glib
lib/idn/2
{% endblock %}

{% block bld_tool %}
bld/gtkdoc
{% endblock %}

{% block configure_flags %}
--disable-gtk-doc
--enable-introspection=no
--enable-vala=no
{% endblock %}
