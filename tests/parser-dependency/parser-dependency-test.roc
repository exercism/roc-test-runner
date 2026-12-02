app [] {
	parser: "https://github.com/lukewilliamboswell/roc-parser/releases/download/7.0.0/AQYo9jyEyvvZDqbburZzjF2v1H2Ei1PSsipXYeQypWyh.tar.zst",
}

# Importing the parser must work offline, including its own Unicode dependency.
import parser.Parser

expect Parser.Utf8.string("é").parse_str("é") == Ok("é")
