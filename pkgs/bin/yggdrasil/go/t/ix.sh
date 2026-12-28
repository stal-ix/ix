{% extends '//die/go/build.sh' %}

{% block pkg_name %}
yggdrasil-go
{% endblock %}

{% block version %}
0.5.16
{% endblock %}

{% block go_url %}
https://github.com/yggdrasil-network/yggdrasil-go/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
55521a05e3ef9c4a37f3b368253349e75886d9790a633dfeb603390a389386ae
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
