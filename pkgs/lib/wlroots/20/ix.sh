{% extends '//lib/wlroots/19/ix.sh' %}

{% block pkg_name %}
wlroots
{% endblock %}

{% block version %}
0.20.3
{% endblock %}

{% block fetch %}
https://gitlab.freedesktop.org/wlroots/wlroots/-/archive/{{self.version().strip()}}/wlroots-{{self.version().strip()}}.tar.bz2
86194f3360217e1aa65b48422f236d54659d5c1725e4354d64c100da4840be1e
{% endblock %}
