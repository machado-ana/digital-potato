/* Lab 07: act01 - mux21 */

module mux21 (
  input  wire s,
  input  wire a,
  input  wire b,
  output wire y
);

  assign y = (~s & a) | (s & b);

endmodule
