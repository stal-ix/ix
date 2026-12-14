{% extends '//die/c/ix.sh' %}

{% block pkg_name %}
nim
{% endblock %}

{% block version %}
2.4.4
{% endblock %}

{% block fetch %}
https://nim-lang.org/download/nim-{{self.version().strip()}}.tar.xz
cbca6a1e440c2b76bd79ba0de4930c7095431609f916c99835a96eb9d67418f0
{% endblock %}

{% block bld_libs %}
lib/c
{% endblock %}

{% block build_flags %}
no_werror
{% endblock %}

{% block nim_cpu %}
{{{'x86_64': 'amd64', 'aarch64': 'arm64', 'armv7': 'arm'}.get(target.gnu_arch, target.gnu_arch)}}
{% endblock %}

{% block nim_os %}
{{{'darwin': 'macosx', 'mingw32': 'windows'}.get(target.os, target.os)}}
{% endblock %}

{% block install %}
mkdir -p ${out}/bin ${out}/share/nim/bin
cp bin/nim{{target.exe_suffix}} ${out}/share/nim/bin/
cp -R lib config ${out}/share/nim/
ln -s ../share/nim/bin/nim{{target.exe_suffix}} ${out}/bin/nim{{target.exe_suffix}}
{% endblock %}
