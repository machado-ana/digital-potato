/* Lab 07: act03 - hex2ssd */

module hex2ssd (
  input  [3:0] data,
  output [6:0] ssd
);

  wire a, b, c, d;

  assign {d, c, b, a} = data;

  assign ssd[6] = (~b & ~d & ~c) | (b & a & ~d & c) | (~b & ~a & d & c);
  assign ssd[5] = (a & ~c & ~d) | (b & ~c & ~d) | (a & ~b & c & d) | (a & b & ~d);
  assign ssd[4] = (a & ~d) | (~b & ~d & c) | (~b & a & ~c);
  assign ssd[3] = (~b & ~a & ~d & c) | (~b & a & ~c) | (b & a & c) | (b & ~a & d & ~c);
  assign ssd[2] = (b & ~a & ~d & ~c) | (~a & d & c) | (b & d & c);
  assign ssd[1] = (~a & d & c) | (~b & a & ~d & c) | (b & a & d) | (b & ~a & c);
  assign ssd[0] = (~b & ~a & ~d & c) | (~b & a & ~d & ~c) | (~b & a & d & c) | (b & a & d & ~c);

endmodule

