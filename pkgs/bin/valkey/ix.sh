{% extends '//bin/redis/t/ix.sh' %}

{% block pkg_name %}
valkey
{% endblock %}

{% block version %}
9.2.2
{% endblock %}

{% block fetch %}
https://github.com/valkey-io/valkey/archive/refs/tags/{{self.version().strip()}}.tar.gz
3f9c5968701a17f16497f77396e2d1ea658c65533a455a0584d7d93fb6c072c8
{% endblock %}
