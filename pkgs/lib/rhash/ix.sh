{% extends '//die/c/make.sh' %}

{% block pkg_name %}
RHash
{% endblock %}

{% block version %}
1.4.7
{% endblock %}

{% block fetch %}
https://github.com/rhash/RHash/archive/refs/tags/v{{self.version().strip()}}.tar.gz
fd0c9a540a542dfbdd3474edc2e15f4f77bc91db778e2581f6a2a80f1f5c82c6
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block configure %}
sh ./configure \
    --enable-static \
    --enable-lib-static \
    --disable-lib-shared \
    --prefix=${out}
{% endblock %}
