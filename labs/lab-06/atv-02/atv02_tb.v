/* Lab 06: atv02 - conversor */

module atv02_tb;
  reg  [3:0] in;
  wire [3:0] out;

  // instanciando o módulo
  atv02 dut (
    in[3],
    in[2],
    in[1],
    in[0],
    out[3],
    out[2],
    out[1],
    out[0]
  );

  // geração do arquivo de onda
  initial begin
    $dumpfile("sim/atv02_tb.vcd");
    $dumpvars(0, atv02_tb);
  end

  // monitor
  initial begin
    $monitor(
      "    [%02t] | %4b | %4b",
      $time, in, out
    );
  end

  // atribuição das entradas
  initial begin
    $display(" > Atv. 02: iniciando simulacao...");
    $display("   tempo | hgfe | dcba ");
    in = 4'b0000; #10;
    in = 4'b0001; #10;
    in = 4'b0011; #10;
    in = 4'b0100; #10;
    in = 4'b0101; #10;
    in = 4'b0111; #10;
    in = 4'b1001; #10;
    in = 4'b1011; #10;
    in = 4'b1100; #10;
    in = 4'b1101; #10;
    $display(" > Simulacao finalizada!");
    $finish;
  end

endmodule
