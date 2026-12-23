/* Lab 00: testbench */

module inversor_tb;
  reg a_test;
  wire y_test;

  // instanciando o módulo
  inversor dut (
    .a(a_test),
    .y(y_test)
  );

  initial begin
    // arquivo de onda
    $dumpfile("sim/simulacao.vcd");
    $dumpvars(0, inversor_tb);

    // atribuindo as entradas
    a_test = 0; #10;
    a_test = 1; #10;
    a_test = 0; #10;

    $display("Simulacao Concluida!");
    $finish;
  end

endmodule
