{% extends '//die/go/build.sh' %}

{% block pkg_name %}
reproxy
{% endblock %}

{% block version %}
1.7.6
{% endblock %}

{% block go_url %}
https://github.com/umputun/reproxy/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
bbb5226b99d9fa4f9f9b951ecf53b9b0979ad55ef6cb92e4a985779ca4ce6c19
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}

{% block unpack %}
{{super()}}
cd app
{% endblock %}

{% block go_bins %}
app
{% endblock %}

{% block install %}
{{super()}}
mv ${out}/bin/app ${out}/bin/reproxy
{% endblock %}
