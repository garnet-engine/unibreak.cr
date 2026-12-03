# Windows has no pkg-config; vcpkg's x64-windows import library is found on
# CRYSTAL_LIBRARY_PATH instead (see the README).
{% if flag?(:win32) %}
  @[Link("unibreak")]
{% else %}
  @[Link("unibreak", pkg_config: "libunibreak")]
{% end %}
lib LibUnibreak
  fun set_linebreaks_utf8(text : UInt8*, length : LibC::SizeT, language : UInt8*, breaks : UInt8*)
  fun set_graphemebreaks_utf8(text : UInt8*, length : LibC::SizeT, language : UInt8*, breaks : UInt8*)
end
