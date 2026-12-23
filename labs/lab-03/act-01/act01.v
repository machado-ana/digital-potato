/* Lab 02: act01 */

// using a bus
module act01 (
  input  wire [2:0] in,
  output wire [1:0] out
);
  wire n1, n2, n3, n4;

  /* data flow notation
  assign n1 = in[0] & in[1];
  assign out[0] = n1 & in[1];
  ... */

  // primitive notation
  xor I1 (n1, in[0], in[1]);
  and I2 (n2, in[0], in[1]);
  xor I3 (out[0], n1, in[2]);
  and I4 (n3, in[0], in[2]);
  and I5 (n4, in[1], in[2]);
  or  I6 (out[1], n2, n3, n4);

endmodule
