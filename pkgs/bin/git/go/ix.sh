{% extends '//die/go/build.sh' %}

{% block pkg_name %}
go-git
{% endblock %}

{% block version %}
5.19.5
{% endblock %}

{% block go_url %}
https://github.com/go-git/go-git/archive/refs/tags/v{{self.version().strip()}}.tar.gz
{% endblock %}

{% block go_sha %}
7137fd50691118e4b3479b37076acec0cc40148588448de139ae19f7905affa4
{% endblock %}

{% block unpack %}
{{super()}}
cd cli/go-git
{% endblock %}

{% block go_bins %}
go-git
{% endblock %}

{% block go_tool %}
bin/go/lang/27
{% endblock %}
