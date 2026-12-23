/* Assignment 02: priority encoder */

module priority_encoder (
  input  a, b, c, d,
  output x, y, z
);

  assign x = (~d & c) | (~d & ~b & a);
  assign y = (~d & c) | (~d & b);
  assign z = d | (~c & b) | (~c & a);

endmodule

