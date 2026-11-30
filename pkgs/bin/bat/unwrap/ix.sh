{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
bat
{% endblock %}

{% block version %}
0.27.0
{% endblock %}

{% block cargo_url %}
https://github.com/sharkdp/bat/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
211e44be6211d5907c668560d305912ce490ea60635addada682c43e3b0d22f4
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/iconv
lib/git/2
lib/oniguruma
{% endblock %}

{% block cargo_bins %}
bat
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
