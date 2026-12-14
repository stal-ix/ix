{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
yash
{% endblock %}

{% block version %}
2.62
{% endblock %}

{% block fetch %}
https://github.com/magicant/yash/releases/download/{{self.version().strip()}}/yash-{{self.version().strip()}}.tar.xz
e420fadc622f4b3f49aaf1df76acde62e4e0a61d488f3b922124e6131d03bffb
{% endblock %}

{% block c_rename_symbol %}
vfree
wordfree
add_history
{% endblock %}

{% block bld_tool1 %}
bld/gettext
{% endblock %}
