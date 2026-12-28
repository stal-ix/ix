{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
microsoft-edit
{% endblock %}

{% block version %}
2.1.0
{% endblock %}

{% block cargo_url %}
https://github.com/microsoft/edit/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
11f4cfe41ca80ce886fa9f0d8ffa598cb8f646ad5a151d23aec3fe3455783d36
{% endblock %}

{% block cargo_bins %}
edit
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}

{% block bld_libs %}
lib/icu/dl
{% endblock %}
