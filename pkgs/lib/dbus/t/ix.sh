{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
dbus
{% endblock %}

{% block version %}
1.16.6
{% endblock %}

{% block fetch %}
https://dbus.freedesktop.org/releases/dbus/dbus-{{self.version().strip()}}.tar.xz
b22886548ec21a2a8347b47f32f0b97ec911c4cac86c421dc1e9ac52ed4d354a
{% endblock %}

{% block lib_deps %}
lib/c
lib/expat
{% endblock %}

{% block meson_flags %}
{% if stalix %}
system_socket="/var/run/dbus/system_bus_socket"
{% endif %}
{% endblock %}

{% block install %}
{{super()}}
cd ${out}
rm -rf etc var share/dbus-1
{% endblock %}
