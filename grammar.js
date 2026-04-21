module.exports = grammar({
  name: 'component_radl',

  extras: $ => [
    /\s/,
    $.line_comment,
    $.block_comment,
  ],

  rules: {
    source_file: $ => repeat($.declaration),

    declaration: $ => choice(
      $.type_alias,
      $.entity_decl,
      $.interface_decl,
      $.component_decl,
    ),

    // type Foo = Bar;
    type_alias: $ => seq(
      'type',
      field('name', $.identifier),
      '=',
      field('target', $.type_ref),
      ';',
    ),

    // entity Foo { ... }
    entity_decl: $ => seq(
      'entity',
      field('name', $.identifier),
      '{',
      repeat($.field_decl),
      '}',
    ),

    field_decl: $ => seq(
      field('name', $.identifier),
      ':',
      field('type', $.type_ref),
      ';',
    ),

    // interface Foo { ... }
    interface_decl: $ => seq(
      'interface',
      field('name', $.identifier),
      '{',
      repeat($.service_decl),
      '}',
    ),

    service_decl: $ => seq(
      'service',
      field('role', $.service_role),
      field('name', $.identifier),
      '(',
      optional(seq(
        $.param,
        repeat(seq(',', $.param)),
      )),
      ')',
      '->',
      field('return_type', $.type_ref),
      ';',
    ),

    service_role: $ => choice('command', 'query'),

    param: $ => seq(
      field('name', $.identifier),
      ':',
      field('type', $.type_ref),
    ),

    // component Foo atomic { ... }
    component_decl: $ => seq(
      'component',
      field('name', $.identifier),
      field('kind', $.component_kind),
      '{',
      repeat($.component_member),
      '}',
    ),

    component_kind: $ => choice('atomic', 'composite'),

    component_member: $ => choice(
      $.port_decl,
      $.part_decl,
      $.connection_decl,
    ),

    // provides foo : IFoo (= self.bar)?;
    port_decl: $ => seq(
      field('direction', $.port_direction),
      field('name', $.identifier),
      ':',
      field('interface', $.identifier),
      optional(seq('=', field('delegation', $.endpoint))),
      ';',
    ),

    port_direction: $ => choice('provides', 'requires'),

    // part foo : Bar;
    part_decl: $ => seq(
      'part',
      field('name', $.identifier),
      ':',
      field('component', $.identifier),
      ';',
    ),

    // connect a.x -> b.y;
    connection_decl: $ => seq(
      'connect',
      field('from', $.endpoint),
      '->',
      field('to', $.endpoint),
      ';',
    ),

    endpoint: $ => seq(
      field('owner', $.identifier),
      '.',
      field('port', $.identifier),
    ),

    type_ref: $ => choice(
      $.primitive_type,
      $.identifier,
    ),

    primitive_type: $ => choice('String', 'Int', 'Bool', 'void'),

    identifier: $ => /[_a-zA-Z][\w_]*/,

    line_comment: $ => token(seq('//', /.*/)),

    block_comment: $ => token(seq(
      '/*',
      /[^*]*\*+([^/*][^*]*\*+)*/,
      '/',
    )),
  },
});
