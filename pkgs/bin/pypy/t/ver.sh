{% block version %}
8.1.1
{% endblock %}

{% block py_ver %}
3.12
{% endblock %}

{% block fetch %}
https://github.com/pypy/pypy/archive/refs/tags/release-pypy{{self.py_ver().strip()}}-v{{self.version().strip()}}.tar.gz
9a995ecb30112abcb04312dfc15ee62dc442c2c7df921557d6359582dbe8f47f
{% endblock %}
