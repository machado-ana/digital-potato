/* Trabalho 2: Decodificador Hexadecimal */

module dec_hex_tb; 
  reg  [2:0] entrada;
  wire [6:0] saida;

  // Arquivos de onda
  initial begin
    $dumpfile("sim/dec_hex_tb.vcd");
    $dumpvars(0, dec_hex_tb);
  end

  // Instanciando o circuito
  dec_hex dut (
    .c(entrada[2]),
    .b(entrada[1]),
    .a(entrada[0]),
    .hex0(saida)
  );

  // Atribuindo entradas
  initial begin 
    $display(" > Simulando: Decodificador...");
    $display("   \033[1;35mTempo | CBA | GFEDCBA\033[0;0m");
    entrada = 3'b000; #10;
    entrada = 3'b001; #10;
    entrada = 3'b110; #10;
    entrada = 3'b011; #10;
    entrada = 3'b101; #10;
    $display(" > Simulacao finalizada!");
    $finish;
  end

  initial begin 
    $monitor(
      "    %03t  | %03b | %07b",
      $time,
      entrada,
      saida
    );
  end

endmodule

