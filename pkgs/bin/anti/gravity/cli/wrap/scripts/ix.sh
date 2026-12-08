{% extends '//die/gen.sh' %}

{% block install %}
mkdir -p ${out}/bin

{# The store is read-only, so an update can never land; without this every
   launch would still check, and download each new release only to fail
   replacing itself. Only the exact value "true" is honored upstream. #}
cat << EOF > ${out}/bin/agy
#!/usr/bin/env sh
export AGY_CLI_DISABLE_AUTO_UPDATE=true
exec wrap agy.exe -- "\$@"
EOF

chmod +x ${out}/bin/agy
{% endblock %}
