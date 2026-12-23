/* Lab. 04: module */

module lab04 (
  output wire out,
  input  wire [3:0] in
);
  wire a, b, c, d;

  assign a = in[3];
  assign b = in[2];
  assign c = in[1];
  assign d = in[0];

  assign out = (~a&~b&c) | (~a&b&d) | (b&~c&d) | (~b&c&d);

endmodule
