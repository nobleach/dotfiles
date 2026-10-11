; Syntax highlighting queries for the FreeMarker Template Language (FTL).

; Comments
(comment) @comment

; Literals
(number) @number
(string_literal) @string
(boolean_true) @boolean
(boolean_false) @boolean

; Identifiers & variables
(identifier) @variable

; Interpolation delimiters
(interpolation_start) @punctuation.special

; Directive tags (begin / close aliases render the whole `<#...>` / `[#...]`)
[
  (assign_begin)
  (assign_close)
  (ftl_begin)
  (function_begin)
  (function_close)
  (if_begin)
  (elseif_begin)
  (else_begin)
  (if_close)
  (import_begin)
  (items_begin)
  (items_close)
  (list_begin)
  (list_close)
  (local_begin)
  (local_close)
  (macro_begin)
  (macro_close)
  (switch_begin)
  (switch_close)
  (on_begin)
  (case_begin)
  (default_begin)
  (sep_begin)
  (sep_close)
  (return_begin)
  (break_stmt)
  (continue_stmt)
] @keyword

; Macro calls
[
  (macro_call_begin)
  (macro_call_end)
] @keyword
(macro_namespace) @function
(macro_path) @function

; Function / builtin / property names
(function_name (identifier) @function)
(macro_name) @function
(builtin_name) @function.builtin
(property_identifier) @property

; Operators
[
  (binary_operator)
  (assign_operator)
  (missing_value_operator)
  (not_operator)
  (minus_operator)
  (plus_operator)
] @operator
