{% extends '//die/go/build.sh' %}

{% block pkg_name %}
age
{% endblock %}

{% block version %}
1.4.0
{% endblock %}

{% block go_url %}
https://github.com/FiloSottile/age/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
383ed89f8544c1d057a8b6b644bac851c45bcc604609e38cd58d07ee4fc28587
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
