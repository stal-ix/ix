{% extends '//die/go/build.sh' %}

{% block pkg_name %}
curlie
{% endblock %}

{% block version %}
1.9.0
{% endblock %}

{% block go_url %}
https://github.com/rs/curlie/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
70581008de1b104fd209e93098bae16e27c68793f384c2de24b65bad3ceb382f
{% endblock %}

{% block go_bins %}
curlie
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
