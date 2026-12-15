{% extends '//die/go/build.sh' %}

{% block pkg_name %}
goawk
{% endblock %}

{% block version %}
1.33.0
{% endblock %}

{% block go_url %}
https://github.com/benhoyt/goawk/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
1452292fb9588d914678ab898518065ceeb56d99a58db2ab63b5e8fc0d09e65d
{% endblock %}

{% block go_bins %}
goawk
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
