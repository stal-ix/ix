{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
mawk
{% endblock %}

{% block version %}
1.3.4.20261228
{% endblock %}

{% block fetch %}
https://invisible-mirror.net/archives/mawk/mawk-{{self.version().strip()[:5]}}-{{self.version() | strip | field(3)}}.tgz
3108166074ea57b12e9534b51630cb69783d1c86980c0fe9dea95bf9c779365f
{% endblock %}
