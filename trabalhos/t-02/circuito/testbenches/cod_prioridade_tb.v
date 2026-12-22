/* Trabalho N2: codificador de prioridade */

module cod_prioridade_tb;
  reg  [3:0] entrada;
  wire [2:0] saida;

  // Arquivos de onda
  initial begin
    $dumpfile("sim/cod_prioridade_tb.vcd");
    $dumpvars(0, cod_prioridade_tb);
  end

  // Instanciando o circuito
  cod_prioridade dut (
    .a(entrada[0]),
    .b(entrada[1]),
    .c(entrada[2]),
    .d(entrada[3]),
    .x(saida[2]),
    .y(saida[1]),
    .z(saida[0])
  );

  // Atribuindo entradas
  integer i;
  initial begin 
    $display(" > Simulando: Cod. Prioridade...");
    $display("   \033[1;35mTempo | DCBA | XYZ\033[0;0m");
    for (i=0; i<16; i++) begin 
      entrada = i[3:0]; #10;
    end
    $display(" > Simulacao finalizada!");
    $finish;
  end

  initial begin 
    $monitor(
      "    %03t  | %04b | %03b",
      $time,
      entrada,
      saida
    );
  end

endmodule

