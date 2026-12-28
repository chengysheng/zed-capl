[
  (if_statement)
  (for_statement)
  (while_statement)
  (do_statement)
  (switch_statement)
] @indent

(_
  "{"
  "}" @end) @indent

(compound_statement
  (case_statement
    ":" @start)
  "}" @end) @indent

(compound_statement
  (case_statement)
  (case_statement) @outdent)

(_
  "("
  ")" @end) @indent

(_
  "["
  "]" @end) @indent
