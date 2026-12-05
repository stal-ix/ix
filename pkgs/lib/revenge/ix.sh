{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
librevenge
{% endblock %}

{% block version %}
0.0.7
{% endblock %}

{% block fetch %}
https://downloads.sourceforge.net/project/libwpd/librevenge/librevenge-{{self.version().strip()}}/librevenge-{{self.version().strip()}}.tar.xz
8ffaf60e29ba53a2becb662502987044d718cd5a79ee0dee173a8839b0f31360
{% endblock %}

{% block lib_deps %}
lib/c
lib/z
lib/c++
lib/boost
{% endblock %}

{% block configure_flags %}
--disable-werror
--disable-tests
{% endblock %}
