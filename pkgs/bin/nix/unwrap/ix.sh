{% extends '//die/c/meson.sh' %}

{% block pkg_name %}
nix
{% endblock %}

{% block version %}
2.36.1
{% endblock %}

{% block fetch %}
https://github.com/NixOS/nix/archive/refs/tags/{{self.version().strip()}}.tar.gz
e760d76c5a4ee3435b307d2d0ed7a98998ee686a68eab4a5001be644445f8994
{% endblock %}

{% block bld_libs %}
lib/c
lib/c++
lib/curl
lib/git/2
lib/cpuid
lib/boost(libboost_ver=89)
lib/kernel
lib/brotli
lib/sodium
lib/bzip/2
lib/toml/11
lib/lowdown
lib/seccomp
lib/openssl
lib/archive
lib/blake3/c
lib/editline
lib/sqlite/3
lib/rapidcheck
lib/google/test
lib/boehmgc/c++
lib/bsd/overlay
lib/json/nlohmann(libnlohmann_json_ver=12)
{% endblock %}

{% block bld_tool %}
bin/jq
bld/bash
bld/flex
bin/lowdown
bin/bison/3/8
bld/auto/archive
{% endblock %}

{% block shell %}
bin/bash/lite/sh
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}

{% block meson_tool %}
bld/meson/9
{% endblock %}

{% block meson_strip_dirs %}
{% endblock %}

{% block patch %}
# libgit2 2.0 compatibility, from upstream Nix commit 9b7e4d9ba0ac.
patch -p1 <<'EOF'
diff --git a/src/libfetchers/git-utils.cc b/src/libfetchers/git-utils.cc
--- a/src/libfetchers/git-utils.cc
+++ b/src/libfetchers/git-utils.cc
@@ -44,6 +44,10 @@
 #include <git2/sys/mempack.h>
 #include <git2/tag.h>
 #include <git2/tree.h>
+/* TODO: Switch to git_status_workdir API. */
+#if LIBGIT2_VERSION_CHECK(2, 0, 0)
+#  include <git2/deprecated.h>
+#endif

 #include <boost/unordered/concurrent_flat_set.hpp>
 #include <boost/unordered/unordered_flat_map.hpp>
@@ -142,7 +146,6 @@
 typedef std::unique_ptr<git_commit, Deleter<git_commit_free>> Commit;
 typedef std::unique_ptr<git_reference, Deleter<git_reference_free>> Reference;
 typedef std::unique_ptr<git_describe_result, Deleter<git_describe_result_free>> DescribeResult;
-typedef std::unique_ptr<git_status_list, Deleter<git_status_list_free>> StatusList;
 typedef std::unique_ptr<git_remote, Deleter<git_remote_free>> Remote;
 typedef std::unique_ptr<git_config, Deleter<git_config_free>> GitConfig;
 typedef std::unique_ptr<git_config_backend, decltype([](git_config_backend * backend) {
EOF

find . -type f | while read l; do
    sed -e 's|-Werror=suggest-override||g' \
        -e 's|-Werror=switch-enum||g' \
        -e 's|-Werror=undef||g' \
        -e 's|-Werror=weak-vtables||g' \
        -e 's|-Werror=sign-compare||g' \
        -e 's|-Werror=non-virtual-dtor||g' \
        -e 's|.*prelink.*true.*||' \
        -i ${l}
done

sed -i \
    -e 's|return std::string(s.begin(), i);|return std::string(s.substr(0, i));|' \
    src/libutil/args.cc
sed -i \
    -e 's|return {s, size_t(p - s)};|return {s, p};|' \
    src/libstore/names.cc
sed -i \
    -e 's|std::cmatch match;|std::match_results<std::string_view::const_iterator> match;|' \
    src/libstore/outputs-spec.cc \
    src/libexpr/primops.cc \
    src/nix/diff-closures.cc \
    src/nix/nix-build/nix-build.cc
sed -i \
    -e 's|std::cregex_iterator|std::regex_iterator<std::string_view::const_iterator>|g' \
    src/libexpr/primops.cc
sed -i \
    -e '/^static inline Value \* mkString(EvalState & state, const std::csub_match & match)$/i\template<typename Iterator>' \
    -e 's|const std::csub_match & match)|const std::sub_match<Iterator> \& match)|' \
    src/libexpr/primops.cc

{% endblock %}

{% block meson_flags %}
unit-tests=false
functional-tests=false
json-schema-checks=false
{% endblock %}

{% block cpp_defines %}
SYS_close_range=436
{% endblock %}

{% block setup_target_flags %}
# https://github.com/NixOS/nix/pull/9997/commits/64cbd4c05a413eae55cde784594472f921fc7367
export CFLAGS="${CFLAGS} -UNDEBUG"
{% endblock %}

{% block install %}
mkdir -p ${out}/bin/bin
>${out}/bin/bin/nix
{{super()}}
{% endblock %}
