{% extends '//die/c/autorehell.sh' %}

{% block version %}
3.8a
{% endblock %}

{% block pkg_name %}
tmux
{% endblock %}

{% block fetch %}
https://github.com/tmux/tmux/archive/refs/tags/{{self.version().strip()}}.tar.gz
89f808374732b8459d2adc03256c7020a8130c168c69d4fa22a57ce63442f8ad
{% endblock %}

{% block bld_libs %}
lib/c
lib/event
lib/curses
lib/bsd/init
lib/utf8/proc
lib/bsd/overlay
{% endblock %}

{% block cpp_defines %}
LIBBSD_NETBSD_VIS=1
{% endblock %}

{% block bld_tool %}
bld/byacc
{% endblock %}

{% block configure_flags %}
--enable-utf8proc
{% endblock %}

{% block enable_static %}
{% endblock %}

{% block patch %}
sed -i 's/^int[[:space:]]*optreset;/__attribute__((weak)) int optreset;/' compat/getopt_long.c
{% endblock %}

{% block configure %}
{{super()}}
sed -e 's|.*define.*BSD.*||' -i compat.h
{% endblock %}
