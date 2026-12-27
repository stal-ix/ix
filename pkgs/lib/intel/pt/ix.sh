{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
libipt
{% endblock %}

{% block version %}
2.2.1
{% endblock %}

{% block fetch %}
https://github.com/intel/libipt/archive/refs/tags/v{{self.version().strip()}}.tar.gz
e27a71b6023288d7a5658b99f65d5a9f2c9aea9813092a913a8070a784ea999e
{% endblock %}

{% block env %}
export COFLAGS="--with-libipt-prefix=${out} \${COFLAGS}"
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}
