{% extends '//die/hub.sh' %}

{% block pkg_name %}
antigravity-cli-wrap
{% endblock %}

{% block run_deps %}
bin/anti/gravity/cli/wrap/scripts
bin/wrap
bin/anti/gravity/cli
{% endblock %}
