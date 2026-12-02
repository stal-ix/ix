{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
cmocka
{% endblock %}

{% block version %}
2.0.4
{% endblock %}

{% block fetch %}
https://cmocka.org/files/{{self.version().strip() | field(0)}}.{{self.version().strip() | field(1)}}/cmocka-{{self.version().strip()}}.tar.xz
3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
