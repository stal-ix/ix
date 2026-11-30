{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
memcached
{% endblock %}

{% block version %}
1.6.46
{% endblock %}

{% block fetch %}
https://memcached.org/files/memcached-{{self.version().strip()}}.tar.gz
a2a91689bfef6b773d7c7d4ddeaf9ceaf6b765e496fe62126db04c5251d0c33e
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
