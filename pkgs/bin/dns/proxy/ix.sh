{% extends '//die/go/build.sh' %}

{% block pkg_name %}
dnsproxy
{% endblock %}

{% block version %}
0.87.2
{% endblock %}

{% block go_url %}
https://github.com/AdguardTeam/dnsproxy/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
d9d98cc835cc3aa1ddb74aeec24b2cc0a89703d364097d8b1f2d3c55cee37b53
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}

{% block go_build_flags %}
{{super()}}
-o dnsproxy
{% endblock %}

{% block go_bins %}
dnsproxy
{% endblock %}
