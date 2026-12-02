{% extends '//die/c/make.sh' %}

{% block pkg_name %}
libstemmer_c
{% endblock %}

{% block version %}
3.2.1
{% endblock %}

{% block fetch %}
https://snowballstem.org/dist/libstemmer_c-{{self.version().strip()}}.tar.gz
15f082325f4a9aa5402eaa4af4a97edcac2b5afe96267dde42797de3fc2949e3
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block install %}
cp -R include ${out}/
mkdir ${out}/lib
cp *.a ${out}/lib/
{% endblock %}
