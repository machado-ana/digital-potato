/* Lab 03: ex01 */

module ex01 (
  output wire out,
  input  wire a, b, c, d
);
  wire n1, n2, n3, n4, n5;

  // description with primitives
  xnor I1 (n1, a, b);
  and  I2 (n2, b, c);
  not  I3 (n3, c);
  and  I4 (n4, n3, d);
  or   I5 (n5, n1, n2);
  or   I6 (out, n5, n4);

endmodule
