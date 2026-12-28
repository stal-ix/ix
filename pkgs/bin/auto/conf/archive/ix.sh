{% extends '//die/c/autohell.sh' %}

{% block pkg_name %}
autoconf-archive
{% endblock %}

{% block version %}
2026.12.26
{% endblock %}

{% block fetch %}
https://mirror.tochlab.net/pub/gnu/autoconf-archive/autoconf-archive-{{self.version().strip()}}.tar.xz
82195c897bde411400d15addbf7c6df8c39237e3ae324b336f1beaf3b47349a9
{% endblock %}

{% block patch %}
patch -p0 <<'EOF'
--- m4/ax_ac_print_to_file.m4
+++ m4/ax_ac_print_to_file.m4
@@ -26,6 +26,6 @@
 AC_DEFUN([AX_AC_PRINT_TO_FILE],[
-AC_REQUIRE([AX_FILE_ESCAPES])
 m4_esyscmd(
+AC_REQUIRE([AX_FILE_ESCAPES])
 AX_FILE_ESCAPES
 [
 printf "%s" "$2" > "$1"
EOF
{% endblock %}

{% block bld_tool %}
bld/fake(tool_name=texinfo)
bld/fake(tool_name=makeinfo)
{% endblock %}
