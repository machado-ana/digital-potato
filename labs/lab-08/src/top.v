/* Lab 08: top */

module top (
  input  wire [9:0] sw,
  output wire [2:0] led
);
  wire [3:0] a_top;
  wire [3:0] b_top;

  assign a_top = sw[3:0];
  assign b_top = sw[9:6];

  comp4 comparator (
    .a  (a_top),
    .b  (b_top),
    .eq (led[2]),
    .gt (led[1]),
    .lt (led[0])
  );

endmodule
