# libunibreak for Crystal

`require "unibreak"` supplies typed UTF-8 line and extended-grapheme break analysis over libunibreak. `LibUnibreak` is the low-level FFI surface. The safe objects retain copied byte offsets and expose no native pointers.

```crystal
Unibreak::LineBreaks.new("hello world").offsets # => [6, 11]
Unibreak::GraphemeBreaks.new("x\u0301y").offsets # => [3, 4]
```

Offsets occur after complete UTF-8 characters. Line results include mandatory and allowed opportunities plus the end of input. Grapheme results keep combining sequences and emoji ZWJ sequences together. The optional language is passed to libunibreak's tailoring interface and must be an ASCII tag of at most 63 bytes. Text is limited to 65,536 UTF-8 bytes.

Install libunibreak and `pkg-config` using the target platform's dependency tooling. The wrapper was tested with libunibreak 6.1 on macOS arm64 and is tested in CI on Linux and Windows x64. On Windows, install it with [vcpkg](https://vcpkg.io) (`vcpkg install libunibreak --triplet x64-windows`, which builds a static `unibreak.lib`) and add `<vcpkg>\installed\x64-windows\lib` to `CRYSTAL_LIBRARY_PATH`. libunibreak uses the zlib license; this Crystal wrapper is MIT.

Run `CRYSTAL_CACHE_DIR=/tmp/unibreak-spec crystal spec` from this shard.
