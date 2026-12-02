{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
cmocka
{% endblock %}

{% block version %}
2.0.3
{% endblock %}

{% block fetch %}
https://cmocka.org/files/{{self.version().strip() | field(0)}}.{{self.version().strip() | field(1)}}/cmocka-{{self.version().strip()}}.tar.xz
8523d5b48d86d1e92985bc8ce3687196865a6e3fe38be92dc8c96bde9c4e421a
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
