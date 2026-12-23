/* Atv. 01: Modulo Testbench */

`timescale 1ns/1ps
module atv01_tb;
  // A entrada é definida como registro
  reg  [3:0] a_tb;
  wire [1:0] s_tb;

  // gerando o arquivo de onda
  initial begin
      $dumpfile("sim/atv01_tb.vcd");
      $dumpvars(0, atv01_tb);
  end

  // instanciando o circuito
  atv01 dut (
    .a (a_tb),
    .s (s_tb)
  );

  // o monitor é disparado a cada mudança
  initial begin
    $monitor(
      "[MONITOR]=%0t | Entradas: %b | Saidas: %b",
      $time, a_tb, s_tb
    );
  end

  // atribuição dos valores de entrada
  integer i;
  initial begin
    for (i=0; i<16; i++) begin
      #10; a_tb = i[3:0];

      // display acionado dentro da estrutura for
      $display(
        "[DISPLAY]=%0t | Entradas: %b | Saidas %b",
        $time, a_tb, s_tb
      );
    end

    // finalizando a simulacao
    $display("Simulacao finalizada!");
    $finish;
  end

endmodule
