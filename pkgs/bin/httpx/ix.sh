{% extends '//die/go/build.sh' %}

{% block pkg_name %}
httpx
{% endblock %}

{% block version %}
1.13.0
{% endblock %}

{% block go_url %}
https://github.com/projectdiscovery/httpx/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
68f9c92edefac305881e4d8f21a901bede955681650be0ffffe20b96ac216cca
{% endblock %}

{% block unpack %}
{{super()}}
cd cmd/httpx
{% endblock %}

{% block go_bins %}
httpx
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
