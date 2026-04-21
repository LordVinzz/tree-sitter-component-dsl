; Keywords
[
  "type"
  "entity"
  "interface"
  "component"
  "service"
  "part"
  "connect"
] @keyword

(component_kind) @keyword
(port_direction) @keyword
(service_role) @keyword.modifier

; Primitive types
(primitive_type) @type.builtin

; Declarations - names
(type_alias name: (identifier) @type)
(entity_decl name: (identifier) @type)
(interface_decl name: (identifier) @interface)
(component_decl name: (identifier) @type)

; Members
(field_decl name: (identifier) @property)
(service_decl name: (identifier) @function.method)
(param name: (identifier) @variable.parameter)
(part_decl name: (identifier) @variable)
(port_decl name: (identifier) @property)

; Cross-references
(port_decl interface: (identifier) @type)
(part_decl component: (identifier) @type)
(type_ref (identifier) @type)

; Endpoints
(endpoint owner: (identifier) @variable)
(endpoint port: (identifier) @property)

; Operators
"->" @operator
"=" @operator
"." @punctuation.delimiter
":" @punctuation.delimiter
";" @punctuation.delimiter
"," @punctuation.delimiter
"{" @punctuation.bracket
"}" @punctuation.bracket
"(" @punctuation.bracket
")" @punctuation.bracket

; Array type suffix
(type_ref "[]" @punctuation.bracket)

; Comments
(line_comment) @comment
(block_comment) @comment
