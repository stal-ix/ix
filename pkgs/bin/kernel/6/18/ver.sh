{% block kernel_version %}
6.18.71
{% endblock %}

{% block kernel_sha %}
d11c81147c62c5e79497a5b21c53e157cc76ffca768b677f52d8433664896536
{% endblock %}

{% block kernel_url %}
https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-{{self.kernel_version().strip()}}.tar.xz
{% endblock %}
