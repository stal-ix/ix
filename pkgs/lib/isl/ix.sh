{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
isl
{% endblock %}

{% block version %}
0.28.1
{% endblock %}

{% block fetch %}
https://libisl.sourceforge.io/isl-{{self.version().strip()}}.tar.xz
e8cd19c1647f98eeb331542b057507e6ed7159288ae0012781d7a481992a16ff
{% endblock %}

{% block lib_deps %}
lib/c
lib/gmp
{% endblock %}

{% block host_libs %}
lib/c
{% endblock %}

{% block setup_target_flags %}
export ac_cv_have_decl___builtin_ffs=yes
{% endblock %}

{% block env %}
export COFLAGS="--with-isl=${out} \${COFLAGS}"
{% endblock %}

{% block install %}
{{super()}}
sed -e 's|.*bindir.*||' -i ${out}/lib/pkgconfig/isl.pc
{% endblock %}
