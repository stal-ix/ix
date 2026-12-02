{% extends '//bin/llama/cpp/soft/ix.sh' %}

{% block bld_libs %}
{{super()}}
lib/vulkan/loader
lib/vulkan/drivers
lib/vulkan/headers
{% endblock %}

{% block bld_tool %}
bin/glslc
{% endblock %}

{% block patch %}
patch -p1 <<'EOF'
--- a/ggml/src/ggml-vulkan/vulkan-shaders/rte.glsl
+++ b/ggml/src/ggml-vulkan/vulkan-shaders/rte.glsl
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

{% block cmake_flags %}
GGML_VULKAN=ON
{{super()}}
{% endblock %}
