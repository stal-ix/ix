{% extends '//die/go/build.sh' %}

{% block pkg_name %}
dyff
{% endblock %}

{% block version %}
1.13.1
{% endblock %}

{% block go_url %}
https://github.com/homeport/dyff/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
a61aa7f637208685247d8822e845cf89e02a4bc7e9fafe410dbe4f156f100723
{% endblock %}

{% block unpack %}
{{super()}}
cd cmd/dyff
{% endblock %}

{% block go_bins %}
dyff
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
