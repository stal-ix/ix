{% extends 't/ix.sh' %}

# noauto

{% block pkg_name %}
openssl
{% endblock %}

{% block version %}
4.1.1
{% endblock %}

{% block fetch %}
https://github.com/openssl/openssl/archive/refs/tags/openssl-{{self.version().strip()}}.tar.gz
70c2ff20924032ca78f1fb312dcc80f85e7c20c9c8f034a1b1be1a0fa65fb723
{% endblock %}

{% block env %}
{{super()}}
export COFLAGS="--with-openssl-quic \${COFLAGS}"
{% endblock %}
