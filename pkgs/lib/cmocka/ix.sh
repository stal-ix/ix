{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
cmocka
{% endblock %}

{% block version %}
2.0.5
{% endblock %}

{% block fetch %}
https://cmocka.org/files/{{self.version().strip() | field(0)}}.{{self.version().strip() | field(1)}}/cmocka-{{self.version().strip()}}.tar.xz
84303d93cff31654a52deb500b2593dac188abd4420bafa9cf7ed346670368c1
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
