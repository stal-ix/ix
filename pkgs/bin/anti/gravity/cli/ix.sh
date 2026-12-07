{# Google's Antigravity CLI (agy), the terminal agent rather than the desktop
   app. Upstream's "musl" build is a fully static executable (glibc linked
   in statically, no PT_INTERP, no DT_NEEDED), so it runs as is: no solo
   stub, no loader. The plain command comes from bin/anti/gravity/cli/wrap,
   which also turns the self-updater off. #}

{% extends '//die/std/ix.sh' %}

{% block pkg_name %}
antigravity-cli
{% endblock %}

{% block version %}
1.5.25
{% endblock %}

{% block build_id %}
4542227695927296
{% endblock %}

{% block fetch %}
{% set base = 'https://storage.googleapis.com/antigravity-public/antigravity-cli/' + self.version().strip() + '-' + self.build_id().strip() %}
{% if linux and x86_64 %}
{{base}}/linux-x64-musl/cli_linux_x64_musl.tar.gz
e8f5894f3bc78d8139da53113110761cd3426aa85362f4e68d8c1b9991df9a9f
{% elif linux and aarch64 %}
{{base}}/linux-arm-musl/cli_linux_arm64_musl.tar.gz
85683f699b605ee5a1866b9e762e1f58bbe692e2cf46db9fcb5a0d7ae3397917
{% else %}
{{ix.error('Antigravity CLI ships static builds for Linux x86_64 and aarch64 only')}}
{% endif %}
{% endblock %}

{% block step_unpack %}
mkdir src
cd src
extract0 ${src}/*.tar.gz
{% endblock %}

{% block install %}
mkdir -p ${out}/bin
install -Dm755 antigravity ${out}/bin/agy.exe
{% endblock %}
