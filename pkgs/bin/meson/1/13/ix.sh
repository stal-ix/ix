{% extends '//bin/meson/1/6/ix.sh' %}

{% block pkg_name %}
meson
{% endblock %}

{% block version %}
1.13.1
{% endblock %}

{% block fetch %}
https://github.com/mesonbuild/meson/archive/refs/tags/{{self.version().strip()}}.tar.gz
2802b90493d30db0b390894c691694ef630e7aa7e7d2a0783cf361f080fc74bd
{% endblock %}
