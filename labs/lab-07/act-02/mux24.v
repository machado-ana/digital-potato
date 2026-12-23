/* Lab 07: act02 - mux24 */

module mux24 (
  input  s,
  input  [3:0] a,
  input  [3:0] b,
  output [3:0] y
);

  mux21 m0 (
    .s (s),
    .a (a[0]),
    .b (b[0]),
    .y (y[0])
  );

  mux21 m1 (
    .s (s),
    .a (a[1]),
    .b (b[1]),
    .y (y[1])
  );

  mux21 m2 (
    .s (s),
    .a (a[2]),
    .b (b[2]),
    .y (y[2])
  );

  mux21 m3 (
    .s (s),
    .a (a[3]),
    .b (b[3]),
    .y (y[3])
  );

endmodule
