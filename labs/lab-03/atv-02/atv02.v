/* Lab02: atv02 */

module atv02 (
  output wire out,
  input  wire [3:0] in,   // d3, c2, b1, a0
  output wire pt1, pt2, pt3
);

  // notacao por fluxo de dados
  assign pt1 = ~(in[3] & in[2]);  // d ~& c
  assign pt2 = in[2] ^ in[0];     // c ^ a

  // notacao por primitivas
  nor I3 (pt3, pt1, in[1]);
  nor I4 (out, pt3, pt2);

endmodule
