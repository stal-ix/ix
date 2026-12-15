{% extends '//bin/go/lang/22/ix.sh' %}

{% block version %}
1.26.12
{% endblock %}

{% block fetch %}
https://github.com/golang/go/archive/refs/tags/go{{self.version().strip()}}.tar.gz
37609962271388f6d9b367a1d9d49782b0baec9e033e4850c285507e8ad1870d
{% endblock %}

{% block go_bootstrap %}
bin/go/lang/25
{% endblock %}
