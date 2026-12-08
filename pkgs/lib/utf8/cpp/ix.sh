{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
utfcpp
{% endblock %}

{% block version %}
5.0.1
{% endblock %}

{% block fetch %}
https://github.com/nemtrif/utfcpp/archive/refs/tags/v{{self.version().strip()}}.tar.gz
e9f2bf7fa5f6a0729cbdb9084658951a05016962c223924b956b1f0f1f607942
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
{% endblock %}

{% block cmake_flags %}
UTF8_TESTS=OFF
UTF8_SAMPLES=OFF
{% endblock %}

{% block env %}
export CPPFLAGS="-I${out}/include/utf8cpp \${CPPFLAGS}"
{% endblock %}

{% block install %}
{{super()}}
mkdir -p ${out}/lib/cmake
mv ${out}/share/utf8cpp/cmake ${out}/lib/cmake/utf8cpp
{% endblock %}
