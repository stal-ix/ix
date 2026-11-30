{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
sydbox
{% endblock %}

{% block version %}
3.60.0
{% endblock %}

{% block cargo_url %}
https://gitlab.exherbo.org/sydbox/sydbox/-/archive/v{{self.version().strip()}}/sydbox-v{{self.version().strip()}}.tar.bz2
{% endblock %}

{% block cargo_sha %}
2655df7d9ecbd0f55d1f6f50e1384251574512e4478dc0d20aabfeb380de1ccb
{% endblock %}

{% block bld_libs %}
lib/seccomp
{% endblock %}

{% block c_flags %}
-fPIC
{% endblock %}

{% block cargo_bins %}
syd
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
