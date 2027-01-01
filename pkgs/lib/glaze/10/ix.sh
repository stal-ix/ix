{% extends '//lib/glaze/ix.sh' %}

# noauto

{% block version %}
10.0.0
{% endblock %}

{% block fetch %}
https://github.com/stephenberry/glaze/archive/refs/tags/v{{self.version().strip()}}.tar.gz
f97b9cded54ac8f3b25b77e8c338b16bb731332345a8ca8c456755df1286e77f
{% endblock %}
