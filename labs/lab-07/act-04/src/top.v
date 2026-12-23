/* Lab 07: act04 - top */

module top (
  input  [0:0] s,
  input  [3:0] a,
  input  [3:0] b,
  output [3:0] led,
  output [6:0] hex0
);

  mux24 MUX (
    .s (s),
    .a (a),
    .b (b),
    .y (led)
  );

  hex2ssd SSD (
    .data (led),
    .ssd  (hex0)
  );

endmodule
