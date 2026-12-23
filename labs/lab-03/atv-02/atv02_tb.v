/* Atv. 03: Modulo Testbench */

// `timescale 1ns/1ps
module atv02_tb;
  // definindo as entradas
  reg  [3:0] in_tb;
  wire out_tb;
  wire pt1_tb, pt2_tb, pt3_tb;

  // gerando o sinal de onda
  initial begin
    $dumpfile("sim/atv02_tb.vcd");
    $dumpvars(0, atv02_tb);
  end

  // instanciando o circuito
  atv02 dut (
    out_tb,
    in_tb,
    pt1_tb,
    pt2_tb,
    pt3_tb
  );

  // atribuição dos valores de entrada
  initial begin
    $display(" > Atv. 02: Iniciando simulacao...");
    in_tb = 4'b0001; #10;
    // $display(
    //   " > [DEBUG] in_tb=%4b, in[3]=%b, in[2]=%b, in[1]=%b, in[0]=%b",
    //   in_tb, in_tb[3], in_tb[2], in_tb[1], in_tb[0]
    // );
    in_tb = 4'b1100; #10;
    in_tb = 4'b1010; #10;
    in_tb = 4'b1111; #10;
    $display(" > Simulacao finalizada!");
    $finish;
  end

  // monitor
  initial
  begin
    $monitor(
      "   [%02t] Entrada: %4b | Saida: %b\n",
      $time, in_tb, out_tb,
      "        [debug] pts={%b, %b, %b}",
      pt1_tb, pt2_tb, pt3_tb
    );
  end

endmodule
