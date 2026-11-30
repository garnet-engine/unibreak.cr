require "./lib_unibreak"

module Unibreak
  enum Opportunity : UInt8
    Mandatory       = 0
    Allowed
    Prohibited
    InsideCharacter
    End
  end

  class LineBreaks
    getter text : String
    @values : Array(Opportunity)

    def initialize(@text, language = "und")
      raise ArgumentError.new("Line-break input must be valid UTF-8 within 65536 bytes") unless text.valid_encoding? && text.bytesize <= 65_536
      raise ArgumentError.new("Line-break language must be ASCII within 63 bytes") unless language.ascii_only? && language.bytesize <= 63
      bytes = Array(UInt8).new(text.bytesize, Opportunity::End.value)
      LibUnibreak.set_linebreaks_utf8(text, text.bytesize, language, bytes) unless text.empty?
      @values = bytes.map { |value| Opportunity.from_value(value) }
    end

    # Opportunities are offsets after a UTF-8 character. End-of-text is always
    # a mandatory layout boundary even though libunibreak reports End there.
    def offsets(allowed = true) : Array(Int32)
      result = [] of Int32
      @values.each_with_index do |value, byte|
        result << byte + 1 if value.mandatory? || (allowed && value.allowed?)
      end
      result << text.bytesize unless result.last? == text.bytesize
      result
    end

    def [](byte : Int32) : Opportunity
      @values[byte]
    end
  end

  # Finds grapheme boundaries as UTF-8 byte offsets, including the end of the text.
  class GraphemeBreaks
    getter text : String
    @offsets : Array(Int32)

    def initialize(@text, language = "und")
      raise ArgumentError.new("Grapheme input must be valid UTF-8 within 65536 bytes") unless text.valid_encoding? && text.bytesize <= 65_536
      raise ArgumentError.new("Grapheme language must be ASCII within 63 bytes") unless language.ascii_only? && language.bytesize <= 63
      bytes = Array(UInt8).new(text.bytesize, 1_u8)
      LibUnibreak.set_graphemebreaks_utf8(text, text.bytesize, language, bytes) unless text.empty?
      @offsets = [] of Int32
      bytes.each_with_index { |value, byte| @offsets << byte + 1 if value == 0 }
      @offsets << text.bytesize unless @offsets.last? == text.bytesize
    end

    def offsets : Array(Int32)
      @offsets.dup
    end
  end
end
