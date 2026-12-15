{% extends '//bin/go/lang/22/ix.sh' %}

{% block version %}
1.27.5
{% endblock %}

{% block fetch %}
https://github.com/golang/go/archive/refs/tags/go{{self.version().strip()}}.tar.gz
1f980e9b0e461399874c1455738650dd6438b710c5f2c6fc33fc9f607dca7190
{% endblock %}

{% block go_bootstrap %}
bin/go/lang/26
{% endblock %}
