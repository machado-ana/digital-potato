/* Lab 05: 1-bit adder */

module adder_1b (
    input a,
    input b,
    input ci,
    output s,
    output co
);

  // the outputs come from one Karnaugh map
  // for s and another for co
  assign s  = (~a & ~b & ci) | (~a & b & ~ci) | (a & b & ci) | (a & ~b & ~ci);
  assign co = (a & b) | (a & ci) | (b & ci);

endmodule
