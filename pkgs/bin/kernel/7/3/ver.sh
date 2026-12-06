{% block kernel_version %}
7.3.8
{% endblock %}

{% block kernel_sha %}
92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec
{% endblock %}

{% block kernel_url %}
https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-{{self.kernel_version().strip()}}.tar.xz
{% endblock %}
