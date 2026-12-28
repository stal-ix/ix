{% block kernel_version %}
7.3.11
{% endblock %}

{% block kernel_sha %}
8113b22d40f3b971283e134e5c666b3ad7f3874d9c1e9bbc0356ca3ff6cfc65e
{% endblock %}

{% block kernel_url %}
https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-{{self.kernel_version().strip()}}.tar.xz
{% endblock %}
