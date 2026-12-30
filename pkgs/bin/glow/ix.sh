{% extends '//die/go/build.sh' %}

{% block pkg_name %}
glow
{% endblock %}

{% block version %}
3.1.1
{% endblock %}

{% block go_url %}
https://github.com/charmbracelet/glow/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
a86ad64fb7dfa06dae2b06308163d44e8b06f1966d3e4e36d7349eafbff38aff
{% endblock %}

{% block go_bins %}
glow
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
