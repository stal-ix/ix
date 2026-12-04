{% extends '//die/c/cmake.sh' %}

{% block version %}
134
{% endblock %}

{% block pkg_name %}
binaryen
{% endblock %}

{% block fetch %}
https://github.com/WebAssembly/binaryen/archive/refs/tags/version_{{self.version().strip()}}.tar.gz
009e0f68a5a9a688f56c78e0af1610b47cfb7439d7e2eee7791deb63c8eddbcd
{% endblock %}

{% block bld_libs %}
lib/c
lib/c++
{% endblock %}

{% block bld_tool %}
{% if linux %}
bin/muslstack
{% endif %}
{% endblock %}

{% block cmake_flags %}
BUILD_TESTS=OFF
ENABLE_WERROR=OFF
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}

{% block install %}
{{super()}}
{% if linux %}
{# binaryen's passes recurse deep in worker threads; musl's default thread
   stack overflows on a module the size of ImageMagick #}
for x in ${out}/bin/wasm-*; do
    muslstack -s 8388608 ${x}
done
{% endif %}
{% endblock %}
