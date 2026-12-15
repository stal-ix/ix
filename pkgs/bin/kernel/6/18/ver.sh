{% block kernel_version %}
6.18.68
{% endblock %}

{% block kernel_sha %}
9d7f704852de64d324b3583de3c639762895dfb4a00ef788a7109ac6591e340b
{% endblock %}

{% block kernel_url %}
https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-{{self.kernel_version().strip()}}.tar.xz
{% endblock %}
