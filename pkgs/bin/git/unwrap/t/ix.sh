{% extends '//die/c/make.sh' %}

{% block pkg_name %}
git
{% endblock %}

{% block version %}
2.98.0
{% endblock %}

{% block fetch %}
https://github.com/git/git/archive/refs/tags/v{{self.version().strip()}}.tar.gz
a8e1aa312fd1f1651e48a151b66f9d0679a7ab35834710c6a4199cd021d9ae44
{% endblock %}
