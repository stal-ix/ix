{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
zoxide
{% endblock %}

{% block version %}
0.11.0
{% endblock %}

{% block cargo_url %}
https://github.com/ajeetdsouza/zoxide/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
49d72295881583d513c9d50ecd4c20a3649812d2af868c8367a57320bc124a95
{% endblock %}

{% block cargo_bins %}
zoxide
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
