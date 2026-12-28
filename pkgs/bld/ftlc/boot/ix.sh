{% extends '//die/c/ix.sh' %}

{# stage 0 of docs/build.md: the first ftlc, built without an ftlc.
   Upstream names g++ 14 for it; clang with libc++ is what ix has. #}

{% include '//bin/ftlc/target.sh' %}

{% block fetch %}
{% include '//bin/ftlc/ver.sh' %}
{% endblock %}

{% block bld_libs %}
lib/c
lib/c++
{% endblock %}

{# its own operator new and delete collide with the allocator of lib/c #}
{% block cpp_defines %}
FTLC_SYSTEM_MALLOC=1
{% endblock %}

{% block build %}
mkdir -p build/gen
c++ -std=c++23 src/tools/mkembed.cpp -o build/mkembed
build/mkembed src build/gen {{ftlc_target}}
c++ -std=c++23 {{(ftlc_defines + ftlc_hosted) | fix_list}} -Isrc -Ibuild/gen src/tools/mkimage.cpp -o build/mkimage
build/mkimage build/gen/libimage.bin build/gen/libimage_embed.cpp
c++ -std=c++23 -w {{(ftlc_defines + ftlc_hosted) | fix_list}} -Isrc -Ibuild/gen src/unity.cpp -o build/stage0
{% endblock %}

{% block install %}
mkdir ${out}/bin
cp build/stage0 ${out}/bin/ftlc
{% endblock %}
