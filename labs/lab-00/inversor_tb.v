/* Lab 00: Testbench */

module inversor_tb;
  reg a_test;
  wire y_test;

  // Instanciando o módulo
  inversor dut (
    .a(a_test),
    .y(y_test)
  );

  initial begin
    // Arquivo de onda
    $dumpfile("sim/simulacao.vcd");
    $dumpvars(0, inversor_tb);

    // Atribuindo as entradas
    a_test = 0; #10;
    a_test = 1; #10;
    a_test = 0; #10;

    $display("Simulacao Concluida!");
    $finish;
  end

endmodule
