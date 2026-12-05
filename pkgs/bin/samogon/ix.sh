{% extends '//die/go/build.sh' %}

{% block go_tool %}
bin/go/lang/25
{% endblock %}

{% block go_url %}
https://github.com/pg83/samogon/archive/refs/tags/8.tar.gz
{% endblock %}

{% block go_sha %}
abe3c5e4ad68ee6234fe0f662bbbf29367b478c9e783d18031b0d1d272fc8ed7
{% endblock %}

{% block go_bins %}
samogon
{% endblock %}

{% block go_tags %}
nosqlite
{% endblock %}
