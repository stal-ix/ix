{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
zellij
{% endblock %}

{% block version %}
0.46.2
{% endblock %}

{% block cargo_url %}
https://github.com/zellij-org/zellij/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
027876707cfe538c3b77f4a3fd2532c86488ec14ce691bc6baa86a41de3f67a8
{% endblock %}

{% block bld_libs %}
lib/curl
lib/openssl
{% endblock %}

{% block cargo_bins %}
zellij
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
