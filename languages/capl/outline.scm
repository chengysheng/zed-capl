; Event handlers, e.g. "on message BDU_20"
(event_handler
  header: (event_header) @name) @item

; Test cases and test functions
(testcase
  "testcase" @context
  name: (identifier) @name) @item

(testfunction
  "testfunction" @context
  name: (identifier) @name) @item

; Functions
(function_definition
  name: (identifier) @name) @item

; Structs and enums
(struct_definition
  "struct" @context
  name: (identifier) @name) @item

(enum_definition
  "enum" @context
  name: (identifier) @name) @item

(enumerator
  name: (identifier) @name) @item

; Global variables inside the variables block, grouped under a collapsible
; "variables" item so long variable lists can be folded in the outline panel.
(variables_block
  "variables" @name) @item

(variables_block
  (declaration
    declarators: (declarator_list
      (declarator
        name: (identifier) @name) @item)))
