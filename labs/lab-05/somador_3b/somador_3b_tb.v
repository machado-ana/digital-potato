/* Lab 05: somador 3 bits */

module somador_3b_tb;
    reg  [2:0] in_a;
    reg  [2:0] in_b;
    reg  cin;
    wire [2:0] soma;
    wire cout;

    // instanciando o modulo
    somador_3b dut (
        .a  (in_a),
        .b  (in_b),
        .ci (cin),
        .s  (soma),
        .co (cout)
    );

    // criacao do arquivo de onda
    initial begin
      $dumpfile("sim/somador_3b_tb.vcd");
      $dumpvars(0, somador_3b_tb);
    end

    // atribuicao das entradas
    integer i;
    initial begin
      for (i=0; i<128; i++) begin
        in_a = i[2:0];
        in_b = i[5:3];
        cin = i[6];
        #10;
        $display(
          "   [%0t] Ent: a = %b; b = %b; ci = %b | Saida: s = %b; co = %b",
          $time, in_a, in_b, cin, soma, cout
        );
      end
    end

endmodule
