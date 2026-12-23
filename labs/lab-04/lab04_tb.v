/* Lab. 04: testbench */

`timescale 1ns/1ps
module lab04_tb;
  reg  [3:0] in_tb;
  wire out_tb;

  // instanciando o modulo
  lab04 dut (
    .out(out_tb),
    .in(in_tb)
  );

  // criação do arquivo de onda
  initial begin
    $dumpfile("sim/lab04_tb.vcd");
    $dumpvars(0, lab04_tb);
  end

  // atribuição das entradas
  integer i;
  initial begin
    $display(" > Lab. 04: iniciando simulacao...");
    for (i=0; i<16; i++) begin
      in_tb = i[3:0]; #10;
      $display(
        "   [%06t] | Entrada: %04b | Saida: %b",
        $time, in_tb, out_tb
      );
    end
    $display(" > Simulacao Concluida!");
    $finish;
  end

endmodule
