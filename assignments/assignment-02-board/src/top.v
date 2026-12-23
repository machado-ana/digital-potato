/* Assignment 02: top module */

module top (
  input  a, b, c, d,
  output [6:0] hex0
);
  wire x, y, z;

  priority_encoder cod (
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .x(x),
    .y(y),
    .z(z)
  );

  hex_decoder dec (
    .c(x),
    .b(y),
    .a(z),
    .hex0(hex0)
  );

endmodule

