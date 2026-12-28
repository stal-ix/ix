{% block kernel_version %}
7.4
{% endblock %}

{% block kernel_sha %}
59e4a4492710120c2bbbb4308a230137d40e5c3addfda656ef443153f02c5db6
{% endblock %}

{% block kernel_url %}
https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-{{self.kernel_version().strip()}}.tar.xz
{% endblock %}
