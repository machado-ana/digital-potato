/* Lab 01: Testbench */

`timescale 1ns / 100ps
module atv01_tb;
  reg a, b, cin;
  wire s, co;

  // arquivo de onda
  initial begin
    $dumpfile("sim/atv01_tb.vcd");
    $dumpvars(0, atv01_tb);
  end

  // instanciando o circuito
  atv01 dut (
    .a(a),
    .b(b),
    .cin(cin),
    .s(s),
    .co(co)
  );

  // atribuição das entradas
  initial begin
    a = 0;
    b = 0;
    cin = 0;
  end

  // estrutura always
  always begin
    #10 b = ~b;
  end

  // mudança sequencial
  initial begin
    #20 a = 1;
    #20 a = 0;
    #20 a = 1;
    #20 a = 0;
  end

  always begin
    #40 cin = 1;
    #40 cin = 0;
  end

  // finalização da simulação
  initial #70 $finish;
endmodule
