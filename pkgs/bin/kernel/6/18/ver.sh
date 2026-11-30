{% block kernel_version %}
6.18.66
{% endblock %}

{% block kernel_sha %}
ec20b4abccab56c0656ae93aa869d650b3436edb6a88cf557b66fb44911811a9
{% endblock %}

{% block kernel_url %}
https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-{{self.kernel_version().strip()}}.tar.xz
{% endblock %}
