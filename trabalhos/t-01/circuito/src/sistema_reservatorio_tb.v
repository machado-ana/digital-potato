/* Trabalho 01: Sistema de Reservatorios */

module sistema_reservatorio_tb;
    reg  a, b, c, d;
    wire aciona_alarme;

    // Geracao do arquivo de onda
    initial begin
        $dumpfile("sim/sistema_reservatorio_tb.vcd");
        $dumpvars(0, sistema_reservatorio_tb);
    end

    // Instanciacao do modulo
    sistema_reservatorio dut (
        .a (a),
        .b (b),
        .c (c),
        .d (d),
        .s (aciona_bomba)
    );

    // Atribuicao das entradas
    integer i;
    initial begin
        $display(" > Iniciando Simulacao...");
        $display("    Tempo  |  A B C D  |  Saida ");
        for (i=0; i<16; i++) begin
            a = i[3];
            b = i[2];
            c = i[1];
            d = i[0];
            #10;
        end
        $display(" > Simulacao finalizada!");
        $finish;
    end

    // Monitor disparado a cada mudanca
    initial begin
        $monitor("     %03t   |  %b %b %b %b  |    %b",
                $time, a, b, c, d, aciona_bomba);
    end

endmodule
