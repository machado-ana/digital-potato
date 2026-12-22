/* Trabalho 01: Sistema de Reservatorios */

module sistema_reservatorio (
    input a,
    input b,
    input c,
    input d,
    output s
);

    assign s = (~a & ~b & ~c) | (~a & ~b & ~d) | (~a & ~c & ~d) | (~b & ~c & ~d);

endmodule
