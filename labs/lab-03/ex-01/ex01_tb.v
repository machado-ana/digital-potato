/* Lab 03: ex01 testbench */

`timescale 1ns/1ps
module ex01_tb;
  // declarando entradas e saidas
  reg  a, b, c, d;
  wire out;

  // arquivo da simulacao
  initial begin
    $dumpfile("sim/ex01_tb.vcd");
    $dumpvars(0, ex01_tb);
  end

  // instanciando o circuito
  ex01 dut (out, a, b, c, d);

  // atribuicao das entradas
  initial begin
    $display(" > Ex. 01: Iniciando simulacao...");
    {a, b, c, d} = 4'b1100; #10;
    {a, b, c, d} = 4'b0011; #10;
    {a, b, c, d} = 4'b0101; #10;
    {a, b, c, d} = 4'b0110; #10;
    {a, b, c, d} = 4'b1000; #10;
    {a, b, c, d} = 4'b1011; #10;
    $display(" > Simulacao finalizada!");
    $finish;
  end

  // monitor
  initial begin
    $monitor(
      "   [%05tns] Entrada: %b%b%b%b | Saida: %b",
      $time, a, b, c, d, out
    );
  end

endmodule
