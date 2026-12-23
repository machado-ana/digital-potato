/* Atv. 01: Criacao do Modulo */

// Utilizando barramentos (vetores)
module atv01 (
  input  wire [3:0] a,  // Info de entrada com 4 fios
  output wire [1:0] s   // Info de saida com 2 fios
);

  assign s[0] = &a;   // Operador E bit a bit
  assign s[1] = |a;   // Operador OU bit a bit

endmodule
