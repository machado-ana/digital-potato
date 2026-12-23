/* Lab 05: somador 1 bit */

`timescale 1ns/1ps
module somador_1b_tb;
    reg  a_tb;
    reg  b_tb;
    reg  ci_tb;
    wire s_tb;
    wire co_tb;

    // instanciando o modulo
    somador_1b dut (
      .a  (a_tb),
      .b  (b_tb),
      .ci (ci_tb),
      .s  (s_tb),
      .co (co_tb)
    );

    // geracao dos arquivos de onda
    initial begin
      $dumpfile("sim/somador_1b_tb.vcd");
      $dumpvars(0, somador_1b_tb);
    end

    // atribuicao das entradas
    integer i;
    initial begin
      $display(" > Iniciando Simulacao...");
      for (i=0; i<8; i++) begin
        a_tb = i[2];
        b_tb = i[1];
        ci_tb = i[0];
        #10;
        $display(
          "   [%0t] Ent: a = %b; b = %b; ci = %b | Saida: s = %b; co = %b",
          $time, a_tb, b_tb, ci_tb, s_tb, co_tb
        );
      end
      $display(" > Simulacao Finalizada!");
      $finish;
    end

endmodule
