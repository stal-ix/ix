{% extends '//lib/ffmpeg/4/ix.sh' %}

# noauto

{% block pkg_name %}
ffmpeg
{% endblock %}

{% block version %}
6.1.7
{% endblock %}

{% block fetch %}
https://ffmpeg.org/releases/ffmpeg-{{self.version().strip()}}.tar.xz
bda602e66efa78163a8c6d3280b984f75e680d6fe4d521761fa8d72c816e2e08
{% endblock %}

{% block lib_deps %}
{% if vulkan %}
lib/vulkan/headers
lib/vulkan/loader
{% endif %}
{{super()}}
{% endblock %}

{% block patch %}
{{super()}}
(base64 -d | patch -p1) << EOF
{% include 'add-av_stream_get_first_dts-for-chromium.patch/base64' %}
EOF
{% endblock %}
