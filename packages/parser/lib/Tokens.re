[@deriving show({ with_path: false })]
type token =
  | EOF
  | WS
  | IDENT(string)
  | FUNCTION(string)
  | NTH_FUNCTION(string)
  | AT_RULE(string)
  | AT_RULE_STATEMENT(string)
  | AT_KEYFRAMES(string)
  | HASH(string)
  | STRING(string)
  | URL(string)
  | DELIM(string)
  | NUMBER(string)
  | FLOAT_DIMENSION((string, string))
  | DIMENSION((string, string))
  | UNICODE_RANGE(string)
  | TAG(string)
  | OPERATOR(string)
  | COMBINATOR(string)
  | INTERPOLATION(list(string))
  | COLON
  | SEMI_COLON
  | COMMA
  | DOT
  | DOUBLE_COLON
  | LEFT_BRACKET
  | RIGHT_BRACKET
  | LEFT_PAREN
  | RIGHT_PAREN
  | LEFT_BRACE
  | RIGHT_BRACE
  | PERCENT
  | AMPERSAND
  | ASTERISK
  | IMPORTANT
  | GTE
  | LTE;

let string_of_char = c => String.make(1, c);

type error =
  | Invalid_code_point
  | Eof
  | New_line;

let show_error =
  fun
  | Invalid_code_point => "Invalid code point"
  | Eof => "Unexpected end"
  | New_line => "New line";

let humanize: token => string =
  fun
  | EOF => "the end"
  | IDENT(str) => str
  | TAG(str) => str
  | FUNCTION(f) => f ++ "("
  | NTH_FUNCTION(f) => f ++ "("
  | AT_KEYFRAMES(at)
  | AT_RULE(at)
  | AT_RULE_STATEMENT(at) => "@" ++ at
  | HASH(h) => "#" ++ h
  | STRING(s) => "\"" ++ s ++ "\""
  | URL(u) => "url(" ++ u ++ ")"
  | DELIM(d) => d
  | NUMBER(s)
  | UNICODE_RANGE(s) => s
  | FLOAT_DIMENSION((num, unit)) => num ++ unit
  | DIMENSION((num, unit)) => num ++ unit
  | WS => "whitespace"
  | COLON => ":"
  | SEMI_COLON => ";"
  | COMMA => ","
  | LEFT_BRACKET => "["
  | RIGHT_BRACKET => "]"
  | LEFT_PAREN => "("
  | RIGHT_PAREN => ")"
  | LEFT_BRACE => "{"
  | RIGHT_BRACE => "}"
  | ASTERISK => "*"
  | DOUBLE_COLON => "::"
  | DOT => "."
  | COMBINATOR(s)
  | OPERATOR(s) => s
  | AMPERSAND => "&"
  | IMPORTANT => "!important"
  | INTERPOLATION(parts) => String.concat(".", parts)
  | PERCENT => "%"
  | GTE => ">="
  | LTE => "<=";

let to_string =
  fun
  | EOF => ""
  | WS => " "
  | IDENT(s) => s
  | FUNCTION(fn) => fn ++ "("
  | NTH_FUNCTION(fn) => fn ++ "("
  | AT_RULE(s) => "@" ++ s
  | AT_RULE_STATEMENT(s) => "@" ++ s
  | AT_KEYFRAMES(s) => "@" ++ s
  | HASH(s) => "#" ++ s
  | STRING(s) => "'" ++ s ++ "'"
  | URL(url) => "url(" ++ url ++ ")"
  | DELIM(s) => s
  | NUMBER(s) => s
  | FLOAT_DIMENSION((n, u)) => n ++ u
  | DIMENSION((n, u)) => n ++ u
  | UNICODE_RANGE(s) => s
  | TAG(s) => s
  | OPERATOR(s) => s
  | COMBINATOR(s) => s
  | INTERPOLATION(v) => "$(" ++ String.concat(".", v) ++ ")"
  | COLON => ":"
  | SEMI_COLON => ";"
  | COMMA => ","
  | DOT => "."
  | DOUBLE_COLON => "::"
  | LEFT_BRACKET => "["
  | RIGHT_BRACKET => "]"
  | LEFT_PAREN => "("
  | RIGHT_PAREN => ")"
  | LEFT_BRACE => "{"
  | RIGHT_BRACE => "}"
  | PERCENT => "%"
  | AMPERSAND => "&"
  | ASTERISK => "*"
  | IMPORTANT => "!important"
  | GTE => ">="
  | LTE => "<=";

let to_debug =
  fun
  | EOF => "EOF"
  | WS => "WS"
  | IDENT(s) => "IDENT('" ++ s ++ "')"
  | FUNCTION(fn) => "FUNCTION(" ++ fn ++ ")"
  | NTH_FUNCTION(fn) => "NTH_FUNCTION(" ++ fn ++ ")"
  | AT_RULE(s) => "AT_RULE('" ++ s ++ "')"
  | AT_RULE_STATEMENT(s) => "AT_RULE_STATEMENT('" ++ s ++ "')"
  | AT_KEYFRAMES(s) => "AT_KEYFRAMES('" ++ s ++ "')"
  | HASH(s) => "HASH('" ++ s ++ "')"
  | STRING(s) => "STRING('" ++ s ++ "')"
  | URL(u) => "URL(" ++ u ++ ")"
  | DELIM(s) => "DELIM('" ++ s ++ "')"
  | NUMBER(s) => "NUMBER('" ++ s ++ "')"
  | FLOAT_DIMENSION((n, u)) => "FLOAT_DIMENSION('" ++ n ++ ", " ++ u ++ "')"
  | DIMENSION((n, u)) => "DIMENSION('" ++ n ++ ", " ++ u ++ "')"
  | UNICODE_RANGE(s) => "UNICODE_RANGE('" ++ s ++ "')"
  | TAG(s) => "TAG('" ++ s ++ "')"
  | OPERATOR(s) => "OPERATOR('" ++ s ++ "')"
  | COMBINATOR(s) => "COMBINATOR(" ++ s ++ ")"
  | INTERPOLATION(v) => "INTERPOLATION('" ++ String.concat(".", v) ++ "')"
  | COLON => "COLON"
  | SEMI_COLON => "SEMI_COLON"
  | COMMA => "COMMA"
  | DOT => "DOT"
  | DOUBLE_COLON => "DOUBLE_COLON"
  | LEFT_BRACKET => "LEFT_BRACKET"
  | RIGHT_BRACKET => "RIGHT_BRACKET"
  | LEFT_PAREN => "LEFT_PAREN"
  | RIGHT_PAREN => "RIGHT_PAREN"
  | LEFT_BRACE => "LEFT_BRACE"
  | RIGHT_BRACE => "RIGHT_BRACE"
  | PERCENT => "PERCENT"
  | AMPERSAND => "AMPERSAND"
  | ASTERISK => "ASTERISK"
  | IMPORTANT => "IMPORTANT"
  | GTE => "GTE"
  | LTE => "LTE";
