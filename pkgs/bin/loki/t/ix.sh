{% extends '//die/go/build.sh' %}

{% block pkg_name %}
loki
{% endblock %}

{% block version %}
3.7.11
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}

{% block go_url %}
https://github.com/grafana/loki/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
4043d01924d94a4b751198a0ba6f9d8d18831c386fab1421e86bda946974c4ae
{% endblock %}
