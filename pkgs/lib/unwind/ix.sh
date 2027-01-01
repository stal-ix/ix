{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
libunwind
{% endblock %}

{% block version %}
1.8.4
{% endblock %}

{% block fetch %}
https://github.com/libunwind/libunwind/archive/refs/tags/v{{self.version().strip()}}.tar.gz
bd4e75ad86439426170637022cfcd0136e4935aac0b4c084f26756c56cfb9ab2
{% endblock %}

{# can not use full lib/c here, cause libc++-16 contains incompatible libunwind.h #}

{% block lib_deps %}
lib/c/naked
lib/ucontext
{% endblock %}

{% block bld_libs %}
lib/bumpalloc/small
{% endblock %}

{% block configure_flags %}
--disable-tests
--disable-minidebuginfo
--disable-zlibdebuginfo
{% endblock %}

{% block install %}
{{super()}}
rm ${out}/include/unwind.h
{% endblock %}
