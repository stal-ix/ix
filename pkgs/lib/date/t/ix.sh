{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
date
{% endblock %}

{% block version %}
3.0.6
{% endblock %}

{% block fetch %}
https://github.com/HowardHinnant/date/archive/refs/tags/v{{self.version().strip()}}.tar.gz
19f393877190e346ecbded5df4bbbb9bbfcc5aa57008becafeaacf5ea32d210b
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}

{% block cmake_flags %}
ENABLE_DATE_TESTING=OFF
BUILD_TZ_LIB=ON
USE_SYSTEM_TZ_DB=ON
{% endblock %}
