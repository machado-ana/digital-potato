/* Lab 03: ex02 testbench */

module ex02_tb;
  reg a, b, c;
  wire s;

  // arquivos da simulacao
  initial begin
    $dumpfile("sim/ex02_tb.vcd");
    $dumpvars(0, ex02_tb);
  end

  // instanciando o módulo
  ex02 dut (s, a, b, c);

  // monitor
  initial begin
    $monitor(
      "    [%02t] | %b %b %b | %b",
      $time, c, b, a, s
    );
  end

  // atribuindo as entradas
  integer i;
  initial begin
    $display(" > Ex. 02: iniciando simulacao...");
    $display("   TEMPO | C B A | S");
    for (i=0; i<8; i++) begin
      c = i[2];
      b = i[1];
      a = i[0];
      #10;
    end
    $display(" > Simulacao finalizada!");
    $finish;
  end

endmodule
