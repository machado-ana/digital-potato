/* Trabalho 2: Decodificador Hexadecimal */

module dec_hex (
  input  c, b, a,
  output [6:0] hex0
);

  /*
  * 000 = apagado;
  * 001 = chave 3;
  * 110 = chave 2;
  * 011 = chave 1;
  * 101 = chave 0;
  */

  assign hex0[6] = (~a & ~b & ~c) | (a & b & ~c) | (a & ~b & c);
  assign hex0[5] = ~c | b | ~a;
  assign hex0[4] = ~c;
  assign hex0[3] = (~b & ~a) | (b & a);
  assign hex0[2] = ~a;
  assign hex0[1] = ~b & ~a;
  assign hex0[0] = (~b & ~a) | (b & a);

endmodule

