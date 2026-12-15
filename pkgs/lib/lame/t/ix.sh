{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
lame
{% endblock %}

{% block version %}
4.1
{% endblock %}

{% block conf_ver %}
2/73
{% endblock %}

{% block fetch %}
https://downloads.sourceforge.net/project/lame/lame/{{self.version().strip()}}/lame-{{self.version().strip()}}.tar.gz
9e429838b6f7d222c1c8b13aba22adf51a3dbb5e85ef835a1a9dc3d17967bb11
{% endblock %}

{% block lib_deps %}
lib/c
lib/mpg123
{% endblock %}

{% block bld_tool %}
bld/nasm
bld/gettext
{% endblock %}

{% block configure_flags %}
--enable-nasm
{% endblock %}
