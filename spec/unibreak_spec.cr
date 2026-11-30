require "spec"
require "../src/unibreak"

it "reports Unicode opportunities as byte offsets after complete characters" do
  breaks = Unibreak::LineBreaks.new("hello world\nnext")
  breaks.offsets.should eq([6, 12, 16])
  breaks[5].allowed?.should be_true
  breaks[11].mandatory?.should be_true
  Unibreak::LineBreaks.new("é x").offsets.should eq([3, 4])
end

it "validates input and always terminates empty text" do
  Unibreak::LineBreaks.new("").offsets.should eq([0])
  expect_raises(ArgumentError) { Unibreak::LineBreaks.new("a", "x" * 64) }
  expect_raises(ArgumentError) { Unibreak::LineBreaks.new("a" * 65_537) }
end

it "keeps combining sequences and emoji ZWJ sequences as grapheme units" do
  Unibreak::GraphemeBreaks.new("x\u0301y").offsets.should eq([3, 4])
  family = "👩‍👩‍👧‍👦!"
  Unibreak::GraphemeBreaks.new(family).offsets.should eq([family.bytesize - 1, family.bytesize])
  copy = Unibreak::GraphemeBreaks.new("ab").offsets
  copy.clear
  Unibreak::GraphemeBreaks.new("ab").offsets.should eq([1, 2])
end
