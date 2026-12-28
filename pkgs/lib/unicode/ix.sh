{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
libunicode
{% endblock %}

{% block version %}
0.10.0
{% endblock %}

{% block fetch %}
https://github.com/contour-terminal/libunicode/archive/refs/tags/v{{self.version().strip()}}.tar.gz
4e464495bd399fda956c5649c92157ef3d4591fbd194b4499a000f1c02386c2f
https://www.unicode.org/Public/17.0.0/ucd/UCD.zip
2066d1909b2ea93916ce092da1c0ee4808ea3ef8407c94b4f14f5b7eb263d28e
https://www.unicode.org/Public/17.0.0/idna/IdnaMappingTable.txt
87f05505dc026fdb2bff16132bdc68a8014675836882a9a2b1844540ad3be382
{% endblock %}

{% block lib_deps %}
lib/c
{% endblock %}

{% block unpack %}
mkdir src
cd src
for s in ${src}/*; do
    case ${s} in
        *.txt)
        ;;
        *)
            extract1 ${s}
        ;;
    esac
done
cp ${src}/UCD.zip ucd-17.0.0.zip
mkdir ucd-17.0.0
cd ucd-17.0.0
unzip ../ucd-17.0.0.zip
cd ..
{% endblock %}

{% block bld_tool %}
bin/unzip
bld/python
{% endblock %}

{% block cmake_flags %}
LIBUNICODE_EXAMPLES=OFF
LIBUNICODE_TESTING=OFF
LIBUNICODE_BENCHMARK=OFF
LIBUNICODE_TOOLS=OFF
LIBUNICODE_BUILD_STATIC=ON
LIBUNICODE_UCD_BASE_DIR=${PWD}
LIBUNICODE_IDNA_DIR=${src}
{% endblock %}
