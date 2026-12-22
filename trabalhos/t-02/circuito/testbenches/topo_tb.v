/* Trabalho 2: Topo */

module topo_tb; 
  reg  [3:0] entrada;
  wire [6:0] saida;

  // Arquivos de onda
  initial begin
    $dumpfile("sim/topo_tb.vcd");
    $dumpvars(0, topo_tb);
  end

  // Instanciando o circuito
  topo dut (
    .a(entrada[0]),
    .b(entrada[1]),
    .c(entrada[2]),
    .d(entrada[3]),
    .hex0(saida)
  );

  // Atribuindo entradas
  integer i;
  initial begin 
    $display(" > Simulando: Topo...");
    $display("   \033[1;35mTempo | DCBA | GFEDCBA\033[0;0m");
    for (i=0; i<16; i++) begin
      entrada = i[3:0]; #10;
    end
    $display(" > Simulacao finalizada!");
    $finish;
  end

  initial begin 
    $monitor(
      "    %03t  | %04b | %07b",
      $time,
      entrada,
      saida
    );
  end

endmodule

