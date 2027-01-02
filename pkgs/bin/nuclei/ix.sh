{% extends '//die/go/build.sh' %}

{% block pkg_name %}
nuclei
{% endblock %}

{% block version %}
3.12.0
{% endblock %}

{% block go_url %}
https://github.com/projectdiscovery/nuclei/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
1efd5e2e9cbd183b8010454a024cf29a5689659450ee6e38458acdfa040088ef
{% endblock %}

{% block unpack %}
{{super()}}
cd cmd/nuclei
{% endblock %}

{% block go_bins %}
nuclei
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
