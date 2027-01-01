{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
xorgproto
{% endblock %}

{% block version %}
2026.2
{% endblock %}

{% block fetch %}
https://www.x.org/releases/individual/proto/xorgproto-{{self.version().strip()}}.tar.xz
3cb81ae5d703fd34089bc08f4999aae34c14822239552e2b97576e58ea0dad46
{% endblock %}

{% block bld_libs %}
lib/c
{% endblock %}

{% block postinstall %}
:
{% endblock %}
