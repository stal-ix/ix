{% extends '//die/std/ix.sh' %}

{# docs/build.md, with bld/ftlc/boot as the installed ftlc. FTLC builds itself
   with its own runtime and library: no C toolchain, no lib/c here. #}

{% include '//bin/ftlc/target.sh' %}

{% block pkg_name %}
ftlc
{% endblock %}

{% block version %}
0.4.25
{% endblock %}

{% block fetch %}
{% include '//bin/ftlc/ver.sh' %}
{% endblock %}

{% block bld_tool %}
bld/ftlc/boot
{% endblock %}

{% block build %}
flags="-std=c++23 -O3 -Wall -Wextra -Wno-unused-parameter"
defines="{{ftlc_defines | fix_list}}"
gen=build/gen
mkdir -p ${gen}

# the tools run here, the library image they make is the target's
ftlc -std=c++23 -O3 src/tools/mkembed.cpp -o build/mkembed
build/mkembed src ${gen} {{ftlc_target}}
ftlc -std=c++23 -O3 ${defines} -Isrc -I${gen} src/tools/mkimage.cpp -o build/mkimage
build/mkimage ${gen}/libimage.bin ${gen}/libimage_embed.cpp

{% if native %}
ftlc ${flags} {{ftlc_hosted | fix_list}} ${defines} -Isrc -I${gen} src/unity.cpp -static -o build/stage1
{% else %}
# a cross compiler that runs here, then the compiler that runs there
ftlc ${flags} ${defines} -Isrc -I${gen} src/unity.cpp -static -o build/cross
build/cross ${flags} {{ftlc_hosted | fix_list}} ${defines} -Isrc -I${gen} src/unity.cpp -o build/stage1
{% endif %}

{% if native and ftlc_target == 'x64-linux' %}
# the published x64-linux binary carries a memo of precompiled runtime code,
# recorded by stage 1 over src/tools/train; stages 2 and 3 are the same bytes
top=${PWD}
mkdir -p build/rtmemo
n=0
for f in src/tools/train/*.c src/tools/train/*.cpp; do
    for o in -O0 -O3; do
        n=$((n + 1))
        mkdir -p build/rtmemo/${n}
        (cd build/rtmemo && FTLC_RTMEMO_RECORD="${PWD}/${n}" FTLC_NOCACHE=1 "${top}/build/stage1" ${o} "${top}/${f}" -o /dev/null)
    done
done
build/mkembed --rtmemo build/rtmemo ${gen}
memo=-DFTLC_RTMEMO_IMAGE=$(sha256sum ${gen}/rtmemo.inc | cut -c1-64)
build/stage1 ${flags} ${memo} -Isrc -I${gen} src/unity.cpp -static -o build/stage2
build/stage2 ${flags} ${memo} -Isrc -I${gen} src/unity.cpp -static -o build/stage3
cmp build/stage2 build/stage3
cp build/stage2 build/ftlc
{% else %}
cp build/stage1 build/ftlc
{% endif %}
{% endblock %}

{% block install %}
mkdir ${out}/bin
cp build/ftlc ${out}/bin/ftlc
{% endblock %}

{# checksums.txt of the release names the binaries a build from source gives:
   x64-linux built here with the memo, the other targets built across #}
{% block test %}
{% if native == (ftlc_target == 'x64-linux') %}
echo "$(grep " ftlc-{{ftlc_target}}\$" checksums.txt | cut -d ' ' -f 1)  build/ftlc" | sha256sum -c
{% endif %}
{% endblock %}
