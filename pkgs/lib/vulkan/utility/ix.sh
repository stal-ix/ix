{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
Vulkan-Utility-Libraries
{% endblock %}

{% block version %}
1.4.370.0
{% endblock %}

{% block fetch %}
https://github.com/KhronosGroup/Vulkan-Utility-Libraries/archive/refs/tags/vulkan-sdk-{{self.version().strip()}}.tar.gz
41af4da957498ec60097b0a06c3cb24472dad1caa2f04e0a3c3ab3b9713e02b6
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/vulkan/headers
{% endblock %}
