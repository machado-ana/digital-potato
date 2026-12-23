/* Lab 08: comp4 */

module comp4 (
  input  wire [3:0] a,
  input  wire [3:0] b,
  output wire eq,
  output wire gt,
  output wire lt
);

  wire e3, g3, l3;
  wire e2, g2, l2;
  wire e1, g1, l1;

  comp1 c3 (
    .a (a[3]), .b (b[3]),
    .eq_in (1'b1), .gt_in (1'b0), .lt_in (1'b0),
    .eq_out (e3), .gt_out (g3), .lt_out (l3)
  );

  comp1 c2 (
    .a (a[2]), .b (b[2]),
    .eq_in (e3), .gt_in (g3), .lt_in (l3),
    .eq_out (e2), .gt_out (g2), .lt_out (l2)
  );

  comp1 c1 (
    .a (a[1]), .b (b[1]),
    .eq_in (e2), .gt_in (g2), .lt_in (l2),
    .eq_out (e1), .gt_out (g1), .lt_out (l1)
  );

  comp1 c0 (
    .a (a[0]), .b (b[0]),
    .eq_in (e1), .gt_in (g1), .lt_in (l1),
    .eq_out (eq), .gt_out (gt), .lt_out (lt)
  );

endmodule
