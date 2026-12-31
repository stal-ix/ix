{% extends '//die/go/build.sh' %}

{% block pkg_name %}
dyff
{% endblock %}

{% block version %}
1.13.0
{% endblock %}

{% block go_url %}
https://github.com/homeport/dyff/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
27508e57f99c096024fbd03d005584f12f42751392049c29d5252bb50b165fe7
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
