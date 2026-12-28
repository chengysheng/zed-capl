; Keywords
[
  "includes"
  "variables"
  "on"
  "struct"
  "enum"
  "message"
  "multiplexed_message"
  "linMessage"
  "linFrame"
  "vanMessage"
  "mostMessage"
  "mostAmsMessage"
  "mostRawMessage"
  "gmlanMessage"
  "a664Message"
  "diagRequest"
  "diagResponse"
  "DiagRequest"
  "DiagResponse"
  "timer"
  "msTimer"
  "mstimer"
  "MSTIMER"
  "testcase"
  "testfunction"
  "const"
  "stack"
] @keyword

[
  "if"
  "else"
  "for"
  "while"
  "do"
  "switch"
  "case"
  "default"
  "break"
  "continue"
  "return"
] @keyword.control

; Built-in types
(primitive_type) @type.builtin
(selector_keyword) @type.builtin
(void_type) @type.builtin
(class_type) @type.builtin
(timer_type) @type.builtin
(sysvar_type) @type.builtin
(db_type) @type.builtin

; Variables (generic; specific captures below override)
(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z\\d_]*$"))

; User-defined and named types
(struct_type name: (identifier) @type)
(enum_type name: (identifier) @type)
(struct_definition name: (identifier) @type)
(enum_definition name: (identifier) @type)
(message_like_type name: (message_name (symbol_path) @type))
(diag_message_type qualifier: (symbol_path) @type)
(diag_message_type qualifier: (string_literal) @string)
(enumerator name: (identifier) @constant)

; Functions and test cases
(function_definition name: (identifier) @function)
(testcase name: (identifier) @function)
(testfunction name: (identifier) @function)

(call_expression function: (identifier) @function)
(call_expression function: (field_expression field: (field_name (identifier) @function)))
(call_expression function: (field_expression field: (field_name (selector_keyword) @function)))

(parameter name: (identifier) @variable.parameter)

; Struct / message fields and selectors
(field_expression field: (field_name (identifier) @property))

; Event handlers
(event_type) @keyword
(event_argument (identifier) @type)

; Special references
(this_expression) @variable.special
(sysvar_reference) @variable.special
(signal_reference) @variable.special

; Preprocessor
(preproc_include_directive) @keyword.preproc @preproc
(preproc_directive) @keyword.preproc @preproc

; Literals
(string_literal) @string
(char_literal) @string
(number) @number
(message_id) @number
(wildcard) @operator

; Operators
[
  "="
  "+="
  "-="
  "*="
  "/="
  "%="
  "&="
  "|="
  "^="
  "<<="
  ">>="
  "++"
  "--"
  "+"
  "-"
  "*"
  "/"
  "%"
  "~"
  "&"
  "|"
  "^"
  "<<"
  ">>"
  "!"
  "&&"
  "||"
  "=="
  "!="
  "<"
  ">"
  "<="
  ">="
  "?"
  ":"
] @operator

; Punctuation
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
[";" "," "." "::"] @punctuation.delimiter

; Comments
(line_comment) @comment
(block_comment) @comment
