{% extends '//lib/python/3/12/t/ix.sh' %}

{% block pkg_name %}
python
{% endblock %}

{% block version %}
3.14.11
{% endblock %}

{% block conf_ver %}
2/72
{% endblock %}

{% block fetch %}
https://www.python.org/ftp/python/{{self.version().strip()}}/Python-{{self.version().strip()}}.tar.xz
700b6544c39dab58dcde2d9358e77a3408995aa1bf9fa6eb51105432fe4e6335
{% endblock %}

{% block cpp_defines %}
USE_SSL=1
USE_NDBM=1
HAVE_NDBM_H=1
SQLITE_OMIT_LOAD_EXTENSION=1
{% endblock %}

{% block c_flags %}
{{super()}}
-Wno-incompatible-function-pointer-types
{% endblock %}

{% block configure_flags %}
{{super()}}
--disable-test-modules
{% endblock %}

{% block bld_tool %}
{{super()}}
bld/wrap/cc/plugins/dedup
{% endblock %}
