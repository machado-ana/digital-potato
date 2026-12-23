/* Lab 08: comp1 */

module comp1 (
  input  wire a,
  input  wire b,
  input  wire eq_in,
  input  wire gt_in,
  input  wire lt_in,
  output wire eq_out,
  output wire gt_out,
  output wire lt_out
);

  assign gt_out = gt_in | (eq_in & a & ~b);
  assign lt_out = lt_in | (eq_in & ~a & b);
  assign eq_out = eq_in & ~(a ^ b);

endmodule
