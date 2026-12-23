/* Lab02: atv01 testbench */

`timescale 1ns/1ps
module atv01_tb;
  reg  [2:0] in_tb;
  wire [1:0] out_tb;

  // Geracao do sinal de onda
  initial begin
    $dumpfile("sim/atv01_tb.vcd");
    $dumpvars(0, atv01_tb);
  end

  // instanciando o circuito
  atv01 dut (
    .in  (in_tb),
    .out (out_tb)
  );

  // atribuição dos valores de entrada
  integer i;
  initial begin
    $display(" > Atv. 01: Iniciando simulacao...");
    for (i=0; i<8; i++) begin
      in_tb = i[2:0];
      #10;
      $display(
        "   [%0t] | Entrada: %3b | Saida: %2b",
        $time, in_tb, out_tb
      );
    end
    $display(" > Simulacao Finalizada!");
    $finish;
  end

endmodule
