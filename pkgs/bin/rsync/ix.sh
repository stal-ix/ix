{% extends '//die/c/autorehell.sh' %}

{% block pkg_name %}
rsync
{% endblock %}

{% block version %}
3.5.3
{% endblock %}

{% block fetch %}
https://download.samba.org/pub/rsync/src/rsync-{{self.version().strip()}}.tar.gz
5e7bf581746e89bceb8f07ee0737e8e507ce8502a939354a24da1411c4dc8446
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/lz4
lib/popt
lib/idn/2
lib/zstd
lib/xxhash
lib/openssl
{% endblock %}
