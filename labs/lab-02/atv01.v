/* Lab 02: atv01 */

// utilizando barramentos (vetores)
module atv01 (
  input  wire [3:0] a,  // info de entrada com 4 fios
  output wire [1:0] s   // info de saida com 2 fios
);

  assign s[0] = &a;   // operador e bit a bit
  assign s[1] = |a;   // operador ou bit a bit

endmodule
