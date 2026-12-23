/* Lab 06: act02 - converter */

module act02 (
  input  wire h, g, f, e,
  output wire d, c, b, a
);

  assign d = h & g;
  assign c = (~h & g & e) | (h & ~g);
  assign b = (~h & g & ~e) | (~g & f) | (h & ~g);
  assign a = (~h & ~g & ~f & e) | (~h & g & ~e)
    | (g & f) | (h & g & e) | (h & f);

endmodule
