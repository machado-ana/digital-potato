/* Assignment 01: water tank system */

module tank_system (
    input a,
    input b,
    input c,
    input d,
    output s
);

    assign s = (~a & ~b & ~c) | (~a & ~b & ~d) | (~a & ~c & ~d) | (~b & ~c & ~d);

endmodule
