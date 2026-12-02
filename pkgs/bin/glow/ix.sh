{% extends '//die/go/build.sh' %}

{% block pkg_name %}
glow
{% endblock %}

{% block version %}
3.1.0
{% endblock %}

{% block go_url %}
https://github.com/charmbracelet/glow/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
d14d408f21f31d63da2c94d0c7c57d6c0fb8e756bc6ada7b3bc8485ff953484f
{% endblock %}

{% block go_bins %}
glow
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
