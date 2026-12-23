/* Assignment 02: hexadecimal decoder */

module hex_decoder (
  input  c, b, a,
  output [6:0] hex0
);

  /*
  * 000 = off;
  * 001 = switch 3;
  * 110 = switch 2;
  * 011 = switch 1;
  * 101 = switch 0;
  */

  assign hex0[6] = (~a & ~b & ~c) | (a & b & ~c) | (a & ~b & c);
  assign hex0[5] = ~c | b | ~a;
  assign hex0[4] = ~c;
  assign hex0[3] = (~b & ~a) | (b & a);
  assign hex0[2] = ~a;
  assign hex0[1] = ~b & ~a;
  assign hex0[0] = (~b & ~a) | (b & a);

endmodule

