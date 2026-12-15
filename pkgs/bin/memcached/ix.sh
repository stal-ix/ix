{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
memcached
{% endblock %}

{% block version %}
1.6.47
{% endblock %}

{% block fetch %}
https://memcached.org/files/memcached-{{self.version().strip()}}.tar.gz
1a8ecf423b528147f8fb7a1ef36228e09e705ca58f8f8aa2efc09e7d43b5b13e
{% endblock %}

{% block bld_libs %}
lib/c
lib/event
{% endblock %}

{% block patch %}
# incoherent NDEBUG usage
echo 'int cache_error = 0;' >> cache.c
{% endblock %}

{% block build_flags %}
shut_up
{% endblock %}
