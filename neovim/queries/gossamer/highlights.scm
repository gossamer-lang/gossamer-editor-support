; This file mirrors tree-sitter-gossamer/queries/highlights.scm.
; It is placed here so neovim's runtimepath query loader can find it
; when the tree-sitter parser is registered as `gossamer`.
; Neovim lets a later pattern override an earlier one on the same node, so
; the catch-alls come first and the specific captures after them.

; Catch-all names
(identifier) @variable
(type_identifier) @type
(primitive_type) @type.builtin

; Comments
(line_comment) @comment
(block_comment) @comment

; Literals
(integer_literal) @number
(float_literal) @number
(boolean_literal) @boolean
(string_literal) @string
(multiline_string_literal) @string
(raw_string_literal) @string
(raw_byte_string_literal) @string
(byte_string_literal) @string
(byte_literal) @character
(char_literal) @character
(interpolated_string_literal) @string
(label) @label

((type_identifier) @type.builtin
  (#match? @type.builtin "^(Arc|BTreeMap|BTreeSet|Box|Deque|DynValue|Fn|I64Vec|Iterator|Map|MaxHeap|MinHeap|Mutex|Never|Option|Queue|Range|Rc|Receiver|Result|RwLock|Sender|Set|Stack|String|U8Vec|Unit|Vec|Weak)$"))

((identifier) @constant.builtin
  (#match? @constant.builtin "^(Some|None|Ok|Err)$"))
((type_identifier) @constant.builtin
  (#match? @constant.builtin "^(Some|None|Ok|Err)$"))

; A trait list or an enum's width written as a plain name: `enum Flag: u1 { .. }`
(type_traits (identifier) @type)

(function_item name: (identifier) @function)
(call_expression function: (identifier) @function.call)
(generic_function function: (identifier) @function.call)
(method_call_expression (identifier) @function.method)
(macro_invocation macro: (identifier) @function.macro)

((identifier) @function.builtin
  (#match? @function.builtin "^(assert|assert_eq|spawn|channel|println|print|eprintln|eprint|format|panic|matches|todo|unimplemented|unreachable|dbg|codegen)$"))

(field_declaration name: (identifier) @variable.member)
(field_expression (identifier) @variable.member .)
(parameter pattern: (identifier) @variable.parameter)
(closure_parameter pattern: (identifier) @variable.parameter)

"|>" @operator

; Only tokens the grammar actually defines may appear here; an unknown
; token makes the whole query fail to load.
[
  "as" "as%" "async" "await" "comptime" "const" "crate" "enum"
  "extern" "fn" "impl" "let" "mod" "mut" "newtype" "package" "packed" "pub" "self"
  "Self" "static" "struct" "super" "trait" "type" "unsafe" "use"
  "weak" "where" "yield"
] @keyword

[
  "if" "else" "match" "loop" "while" "for" "in" "break"
  "continue" "return" "defer" "select" "default" "arena" "cohort"
] @keyword

(reserved_keyword) @keyword
(continue_expression) @keyword

(attribute_item) @attribute
(attribute (identifier) @attribute)

(named_argument name: (identifier) @variable.parameter)
(cohort_header name: (identifier) @variable.parameter)
(map_entry key: (identifier) @variable.member)
(associated_type_binding name: (type_identifier) @type)

(escape_sequence) @string.escape
(format_specifier) @string.special
(interpolation "{" @punctuation.special "}" @punctuation.special)
