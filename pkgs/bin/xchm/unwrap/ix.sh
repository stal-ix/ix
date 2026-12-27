{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
xCHM
{% endblock %}

{% block version %}
1.50
{% endblock %}

{% block fetch %}
https://github.com/rzvncj/xCHM/archive/refs/tags/{{self.version().strip()}}.tar.gz
17839d6ef9575e8ca6fe3b30903a06242372fe9243edde9e2eac77633d6e5f0e
{% endblock %}

{%block bld_libs %}
lib/c
lib/mspack
lib/wx/widgets
{% endblock %}

{% block bld_tool %}
bld/gettext
{% endblock %}
