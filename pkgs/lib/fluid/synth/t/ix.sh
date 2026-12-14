{% extends '//die/c/cmake.sh' %}

{% block pkg_name %}
fluidsynth
{% endblock %}

{% block version %}
2.6.4
{% endblock %}

{% block git_repo %}
https://github.com/FluidSynth/fluidsynth
{% endblock %}

{% block git_branch %}
v{{self.version().strip()}}
{% endblock %}

{% block git_sha %}
673b18729f533c82ce81f046e90a280aacc9b4a07eb59be605f5b30b57296688
{% endblock %}

{% block lib_deps %}
lib/c
lib/c++
lib/glib
{% endblock %}

{% block bld_libs %}
lib/signalsmith/dsp
lib/signalsmith/linear
lib/signalsmith/hilbert
{% endblock %}

{% block patch %}
sed -e 's|FetchContent_MakeAvailable(\(.*\))|add_library(\1 INTERFACE)|' \
    -i signalsmith-audio-basics/CMakeLists.txt
{% endblock %}
