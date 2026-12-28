{% extends '//bin/zathura/t/ix.sh' %}

{% block pkg_name %}
zathura-djvu
{% endblock %}

{% block version %}
2026.12.22
{% endblock %}

{% block fetch %}
https://github.com/pwmt/zathura-djvu/archive/refs/tags/{{self.version().strip()}}.tar.gz
350fd4625576de0c574fe14ec2de04852223e73d9b2f5a9b629474c8e767f8ec
{% endblock %}

{% block lib_deps %}
{{super()}}
lib/djvulibre
{% endblock %}
