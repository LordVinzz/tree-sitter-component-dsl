; Keywords
[
  "type"
  "entity"
  "interface"
  "component"
  "service"
  "part"
  "connect"
  "configuration"
  "instance"
  "wire"
  "deployment"
  "of"
  "on"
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

; Cross-references (type refs and component refs)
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

; Configuration
(configuration_decl name: (identifier) @namespace)
(instance_decl name: (identifier) @variable)
(instance_decl component: (identifier) @type)
(config_endpoint owner: (identifier) @variable)
(config_endpoint port: (identifier) @property)

; Deployment
(deployment_decl name: (identifier) @namespace)
(deployment_decl configuration: (identifier) @namespace)
(deployment_mapping instance: (identifier) @variable)
(deployment_mapping target: (string) @string)

; Comments
(line_comment) @comment
(block_comment) @comment
