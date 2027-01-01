{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
the_silver_searcher
{% endblock %}

{% block version %}
3.0.0
{% endblock %}

{% block fetch %}
https://github.com/ggreer/the_silver_searcher/archive/refs/tags/{{self.version().strip()}}.tar.gz
50febb843ebba736713e040a928089223dca49999d6b7bbbc9fecb90babac6ec
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/xz
lib/pcre/2
{% endblock %}

{% block c_flags %}
-fcommon
{% endblock %}
