; Ethos meaning comes from position, so these captures read structure:
; the root's head, declaration heads, capability heads, import paths.
; A later pattern overrides an earlier one on the same node.

((symbol) @type
  (#match? @type "^[A-Z]"))

; A declaration, variant, or kind head.
(headed
  head: (symbol) @type.definition)
(applied
  head: (symbol) @type)

; Intrinsic names known without import.
((symbol) @type.builtin
  (#any-of? @type.builtin
    "String" "Integer" "Decimal" "Boolean" "Meaning"
    "Option" "Result" "Self"))

; An associated constant: an upper-case name.
((symbol) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; A capability: a lower-case head.
((headed
  head: (symbol) @function)
  (#match? @function "^[a-z_]"))

; An import path segment: `std:clone:Clonable.Clone`.
(headed
  head: (symbol) @module
  separator: (separator ":"))

; The root: Library, Signal, Sema, or Type, at the top of the file.
(source_file
  (symbol) @keyword
  (#any-of? @keyword "Library" "Signal" "Sema" "Type"))
(source_file
  (headed
    head: (symbol) @keyword)
  (#any-of? @keyword "Library" "Signal" "Sema" "Type"))

(separator) @punctuation.delimiter
(rooted ":" @punctuation.delimiter)
["{" "}" "[" "]" "⟦" "⟧" "<" ">"] @punctuation.bracket

(comment) @comment
(string) @string
(meaning) @string.special
