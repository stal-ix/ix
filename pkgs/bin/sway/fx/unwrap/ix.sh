{% extends '//bin/sway/compositor/ix.sh' %}

{% block pkg_name %}
swayfx
{% endblock %}

{% block version %}
0.6.2
{% endblock %}

{% block fetch %}
https://github.com/WillPower3309/swayfx/archive/refs/tags/{{self.version().strip()}}.tar.gz
2d1c1438a30f8d8362f98ee70d5cbe30516952ab35143bf08a77a75cbca6a72e
{% endblock %}

{% block bld_libs %}
lib/scene/fx
{{super()}}
{% endblock %}
