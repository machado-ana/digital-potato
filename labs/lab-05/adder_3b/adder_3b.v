/* Lab 05: 3-bit adder */

module adder_3b (
    input [2:0] a,
    input [2:0] b,
    input ci,
    output [2:0] s,
    output co
);
  wire co0, co1;

  adder_1b sum1 (
    .a  (a[0]),
    .b  (b[0]),
    .ci (ci),
    .s  (s[0]),
    .co (co0)
  );

  adder_1b sum2 (
    .a  (a[1]),
    .b  (b[1]),
    .ci (co0),
    .s  (s[1]),
    .co (co1)
  );

  adder_1b sum3 (
    .a  (a[2]),
    .b  (b[2]),
    .ci (co1),
    .s  (s[2]),
    .co (co)
  );

endmodule
