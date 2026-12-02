app [] {
	parser: "https://github.com/lukewilliamboswell/roc-parser/releases/download/7.0.0/AQYo9jyEyvvZDqbburZzjF2v1H2Ei1PSsipXYeQypWyh.tar.zst",
}

# Keep this separate from packages.roc: declaring unicode there can mask
# the parser package's own pinned Unicode dependency.
# See https://github.com/roc-lang/roc/issues/12738
import parser.Parser

expect Parser.Utf8.string("é").parse_str("é") == Ok("é")
