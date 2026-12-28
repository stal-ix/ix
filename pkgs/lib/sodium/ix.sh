{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
libsodium
{% endblock %}

{% block version %}
1.0.23
{% endblock %}

{% block fetch %}
https://github.com/jedisct1/libsodium/archive/refs/tags/{{self.version().strip()}}-RELEASE.tar.gz
c0c33f431c74b54b02375168589293bacba0cfb17dd5b0e801e4b06d47829b53
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block bld_tool %}
bin/getopt
{% endblock %}

{% block patch %}
rm autogen.sh
{% endblock %}

{% block c_rename_symbol %}
blake2b
blake2b_compress_avx2
blake2b_compress_ref
blake2b_compress_sse41
blake2b_compress_ssse3
blake2b_final
blake2b_init
blake2b_init_key
blake2b_init_key_salt_personal
blake2b_init_param
blake2b_init_salt_personal
blake2b_long
blake2b_pick_best_implementation
blake2b_salt_personal
blake2b_update
{% endblock %}
