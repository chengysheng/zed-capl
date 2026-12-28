(event_handler
  body: (compound_statement
    "{"
    (_)* @function.inside
    "}")) @function.around

(function_definition
  body: (compound_statement
    "{"
    (_)* @function.inside
    "}")) @function.around

(testcase
  body: (compound_statement
    "{"
    (_)* @function.inside
    "}")) @function.around

(testfunction
  body: (compound_statement
    "{"
    (_)* @function.inside
    "}")) @function.around

(struct_definition
  body: (field_declaration_list
    "{"
    (_)* @class.inside
    "}")) @class.around

(enum_definition
  body: (enumerator_list
    "{"
    (_)* @class.inside
    "}")) @class.around

(line_comment) @comment.around
(block_comment) @comment.around
