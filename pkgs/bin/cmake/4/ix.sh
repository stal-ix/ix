{% extends '//bin/cmake/ix.sh' %}

{% block version %}
4.5.2
{% endblock %}

{% block fetch %}
https://github.com/Kitware/CMake/archive/refs/tags/v{{self.version().strip()}}.tar.gz
a507fbbcf88599f96e6f3469abde560e4c5790219ac45fb697fe4be8cf6bb87e
{% endblock %}
