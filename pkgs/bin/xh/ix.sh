{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
xh
{% endblock %}

{% block version %}
0.26.4
{% endblock %}

{% block cargo_url %}
https://github.com/ducaale/xh/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
741e35acbdfa2f3c837cfd533f07358a7cac6c3a2ab990498e618cfc8b16bf4a
{% endblock %}

{% block bld_libs %}
lib/c
lib/oniguruma
{% endblock %}

{% block cargo_features %}
rustls
{% endblock %}

{% block cargo_bins %}
xh
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
