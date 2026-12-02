{% extends '//die/c/cmake.sh' %}

{% block fetch %}
https://github.com/ollama/ollama/archive/refs/tags/v0.12.11.tar.gz
710df5e218a29a2500ed973c81879514b5618df01687373a3467a05f63fe8002
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/vulkan/loader
lib/vulkan/headers
{% endblock %}

{% block build_flags %}
wrap_cc
{% endblock %}

{% block bld_tool %}
bin/glslc
{% endblock %}

{% block patch %}
patch -p1 <<'EOF'
--- a/ml/backend/ggml/ggml/src/ggml-vulkan/vulkan-shaders/rte.glsl
+++ b/ml/backend/ggml/ggml/src/ggml-vulkan/vulkan-shaders/rte.glsl
@@ -2,4 +2,9 @@
+#ifndef RTE_GLSL
+#define RTE_GLSL
+
 #if RTE16
 #extension GL_EXT_spirv_intrinsics : enable
 spirv_execution_mode(capabilities = [4467], 4462, 16); // RoundingModeRTE, 16 bits
 #endif // RTE16
+
+#endif // RTE_GLSL
EOF
{% endblock %}

{% block ninja_build_targets %}
lib/ollama/libggml-vulkan.so
{% endblock %}

{% block install %}
mkdir ${out}/lib
cp ${tmp}/obj/lib/ollama/libggml-vulkan.so ${out}/lib/libggml-vulkan.a
{% endblock %}
