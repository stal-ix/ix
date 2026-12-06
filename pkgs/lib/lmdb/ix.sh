{% extends '//die/c/make.sh' %}

{% block pkg_name %}
LMDB
{% endblock %}

{% block version %}
1.0.4
{% endblock %}

{% block fetch %}
https://git.openldap.org/openldap/openldap/-/archive/LMDB_{{self.version().strip()}}/openldap-LMDB_{{self.version().strip()}}.tar.bz2
844c2417d258d4a525fa8072631e597366d819427d4f4a3ba949cba0b908fc3e
{% endblock %}

{% block unpack %}
{{super()}}
cd libraries/liblmdb
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}

{% block make_flags %}
CC=${CC}
{% endblock %}
