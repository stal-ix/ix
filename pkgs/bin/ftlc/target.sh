{# FTLC's name of the ix target, and the flags docs/build.md gives for it #}

{% set ftlc_target %}
{% if linux and x86_64 %}
x64-linux
{% elif linux and aarch64 %}
a64-linux
{% elif darwin and arm64 %}
a64-macos
{% else %}
{{ix.error('FTLC runs on x86_64 and aarch64 Linux and on arm64 macOS only')}}
{% endif %}
{% endset %}

{% set ftlc_target = ftlc_target.strip() %}

{# x64-linux is the default of src/targets.h, upstream builds it with no defines #}
{% set ftlc_defines %}
{% if ftlc_target != 'x64-linux' %}
-DFTL_ARCH_{{ftlc_target.split('-')[0].upper()}}
-DFTL_OS_{{ftlc_target.split('-')[1].upper()}}
{% endif %}
{% endset %}

{# the plain char FTLC's own source assumes #}
{% set ftlc_hosted %}
{% if ftlc_target == 'a64-linux' %}
-fsigned-char
{% endif %}
{% endset %}
