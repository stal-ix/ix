{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
wireshark
{% endblock %}

{% block version %}
5.0.1
{% endblock %}

{% block fetch %}
https://github.com/wireshark/wireshark/archive/refs/tags/v{{self.version().strip()}}.tar.gz
f068cc0319c541f795e1d070ba5e6e84345aa1ac05fb586d7e5f05742961e918
{% endblock %}

{% block bld_libs %}
lib/c
lib/z
lib/xz
lib/nl
lib/cap
lib/c++
lib/lz4
lib/lzo
lib/sbc
lib/ssh
lib/zstd
lib/pcap
lib/opus
lib/glib
lib/intl
lib/pcre
lib/xml/2
lib/c/ares
lib/snappy
lib/pcre/2
lib/gcrypt
lib/brotli
lib/gnutls
lib/mini/zip
lib/ng/http/2
lib/xiph/speex/dsp
{% endblock %}

{% block cpp_defines %}
file_error=wtap_file_error
{% endblock %}

{% block cmake_flags %}
USE_STATIC=ON
ENABLE_DEBUG=OFF
ENABLE_STATIC=ON
ENABLE_WERROR=OFF
ENABLE_ASSERT=OFF
ENABLE_PLUGINS=OFF
{% endblock %}

{% block bld_tool %}
bld/perl
bld/flex
bld/bison
bld/python
bld/gettext
bin/doxygen
bin/xsltproc
{% endblock %}

{% block build_flags %}
shut_up
{% endblock %}

{% block patch %}
sed -e 's|.*find_package.*CARES.*||' -i CMakeLists.txt
{% endblock %}
