/* Lab 02: act01 */

// using buses (vectors)
module act01 (
  input  wire [3:0] a,  // 4-wire input
  output wire [1:0] s   // 2-wire output
);

  assign s[0] = &a;   // AND reduction operator
  assign s[1] = |a;   // OR reduction operator

endmodule
