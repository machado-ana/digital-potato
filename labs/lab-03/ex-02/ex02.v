/* Lab 03: ex02 */

module ex02 (
  output wire s,
  input  wire a, b, c
);
  wire pt1, pt2, pt3, pt4,
    pt5, pt6, pt7;

  assign pt1 = ~a;
  assign pt2 = pt1 & b;
  assign pt3 = b ^ c;
  assign pt4 = ~(a ^ c);
  assign pt5 = ~b;
  assign pt6 = pt2 | pt3;
  assign pt7 = pt6 & pt4;
  assign s = ~(pt7 ^ pt5);

endmodule
