{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
utfcpp
{% endblock %}

{% block version %}
5.0.2
{% endblock %}

{% block fetch %}
https://github.com/nemtrif/utfcpp/archive/refs/tags/v{{self.version().strip()}}.tar.gz
604220addebc0728d1b63b5c9669a8eaadecfc9a87dd2fb1766d90328cd634e8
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
