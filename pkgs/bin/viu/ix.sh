{% extends '//die/rust/cargo.sh' %}

{% block pkg_name %}
viu
{% endblock %}

{% block version %}
1.8.0
{% endblock %}

{% block cargo_url %}
https://github.com/atanunq/viu/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block cargo_sha %}
1b87e82d0cf75f6403ae95b71f993be02027f4e734a3c871636578ac3f90191c
{% endblock %}

{% block patch %}
# zune-jpeg < 0.5.11: #[target_feature] on safe fn is error since Rust 1.85
sed -i 's/^pub fn /pub unsafe fn /' vendored/zune-jpeg/src/upsampler/avx2.rs
{% endblock %}

{% block cargo_bins %}
viu
{% endblock %}

{% block cargo_tool %}
bld/cargo/96
{% endblock %}
