/* Trabalho 2: Topo */

module topo (
  input  a, b, c, d,
  output [6:0] hex0
);
  wire x, y, z;

  cod_prioridade cod (
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .x(x),
    .y(y),
    .z(z)
  );

  dec_hex dec (
    .c(x),
    .b(y),
    .a(z),
    .hex0(hex0)
  );

endmodule

