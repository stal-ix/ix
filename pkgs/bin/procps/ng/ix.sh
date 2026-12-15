{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
procps
{% endblock %}

{% block version %}
4.0.8
{% endblock %}

{% block fetch %}
https://gitlab.com/procps-ng/procps/-/archive/v{{self.version().strip()}}/procps-v{{self.version().strip()}}.tar.bz2
464f16b84d32475f9b12205d419447688e3a079200c392d3d316a75c3c262140
{% endblock %}

{% block lib_deps %}
lib/c
lib/intl
lib/numa
lib/curses
{% endblock %}

{% block bld_tool %}
bld/gettext
{% endblock %}

{% block setup_target_flags %}
export ac_cv_lib_error_at_line=no
export ac_cv_header_error_h=no
{% endblock %}

{% block configure_flags %}
--disable-w-from
--disable-kill
--disable-rpath
--with-ncurses
--disable-modern-top
{% endblock %}

{% block patch %}
sed -e 's|utmpx.h|utmp.h|' -i src/w.c
rm library/include/numa.h
>library/numa.c
find . -type f -name '*.c' | while read l; do
    sed -e 's|numa_init();||g' -e 's|numa_uninit();||g' -i ${l}
done
{% endblock %}
