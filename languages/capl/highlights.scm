[
  "if" "else" "for" "while" "do" "switch" "case" "default"
  "break" "continue" "return" "variables" "includes" "on"
  "struct" "enum" "message" "testcase" "testfunction"
] @keyword

(primitive_type) @type.builtin
(number) @number
(string_literal) @string
(char_literal) @string
(line_comment) @comment
(block_comment) @comment
(event_type) @keyword
(function_definition name: (identifier) @function)
(call_expression function: (identifier) @function)
(identifier) @variable
