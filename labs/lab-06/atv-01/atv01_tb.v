/* Lab 06: atv01 - codificador de prioridade */

module atv01_tb;
  reg  [3:0] in_tb;
  wire [1:0] out_tb;

  // gerando o arquivo de onda
  initial begin
    $dumpfile("sim/atv01_tb.vcd");
    $dumpvars(0, atv01_tb);
  end

  // instanciando o módulo
  atv01 dut (
    in_tb,
    out_tb
  );

  // monitor
  initial begin
    $monitor(
      "   [%03t] |  %04b  |  %02b",
      $time, in_tb, out_tb
    );
  end

  // atribuindo entradas
  integer i;
  initial begin
    $display(" > Atv. 01: iniciando simulacao...");
    $display("   tempo | inputs | outputs");
    for (i=0; i<16; i++) begin
      in_tb = i[3:0];
      #10;
    end
    $display(" > Simulacao finalizada!");
  end

  initial #160 $finish;

endmodule
