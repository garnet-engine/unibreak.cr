@[Link("unibreak", pkg_config: "libunibreak")]
lib LibUnibreak
  fun set_linebreaks_utf8(text : UInt8*, length : LibC::SizeT, language : UInt8*, breaks : UInt8*)
  fun set_graphemebreaks_utf8(text : UInt8*, length : LibC::SizeT, language : UInt8*, breaks : UInt8*)
end
