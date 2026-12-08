{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
resvg
{% endblock %}

{% block version %}
0.51.0
{% endblock %}

{% block cargo_url %}
https://github.com/RazrFalcon/resvg/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
c6fd13cba1b96003a47db7adc25c8782e9fc1774dc2c3e8090199fb5c485547c
{% endblock %}

{% block unpack %}
{{super()}}
cd crates/resvg
{% endblock %}

{% block cargo_bins %}
resvg
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
