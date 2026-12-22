/* Trabalho 2: Codificador de Prioridade */

module cod_prioridade (
  input  a, b, c, d,
  output x, y, z
);

  assign x = (~d & c) | (~d & ~b & a);
  assign y = (~d & c) | (~d & b);
  assign z = d | (~c & b) | (~c & a);

endmodule

