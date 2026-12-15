{% extends '//die/go/build.sh' %}

{% block pkg_name %}
gojq
{% endblock %}

{% block version %}
0.12.21
{% endblock %}

{% block go_url %}
https://github.com/itchyny/gojq/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
939abd493e4e3c3c58c3877683c29897cbd7ca915677d8296cf096626e1ff496
{% endblock %}

{% block unpack %}
{{super()}}
cd cmd/gojq
{% endblock %}

{% block go_bins %}
gojq
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
