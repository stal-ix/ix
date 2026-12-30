{% extends '//die/c/make.sh' %}

{% block pkg_name %}
liburing
{% endblock %}

{% block version %}
2.16
{% endblock %}

{% block fetch %}
https://github.com/axboe/liburing/archive/refs/tags/liburing-{{self.version().strip()}}.tar.gz
6120bdc3e5ee45ac05a55016355524c2532c3de9f62b945132b723ddf0d7604a
{% endblock %}

{% block lib_deps %}
lib/c
lib/kernel
{% endblock %}

{% block bld_libs %}
lib/shim/gnu
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}

{% block make_flags %}
libgcc_link_flag=-lc
{% endblock %}

{% block make_target %}
library
{% endblock %}

{% block configure %}
sh ./configure --prefix=${out}
{% endblock %}

{% block c_rename_symbol %}
aligned_alloc
{% endblock %}

{% block patch %}
sed -e "s|/tmp/test_bpf_XXXXXX|${TMPDIR}/test_bpf_XXXXXX|" -i configure
echo 'int main() {}' > examples/zcrx.c
{% endblock %}
