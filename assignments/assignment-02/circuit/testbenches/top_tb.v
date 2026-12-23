/* Assignment 02: top module */

module top_tb; 
  reg  [3:0] in_tb;
  wire [6:0] out_tb;

  // waveform file
  initial begin
    $dumpfile("sim/top_tb.vcd");
    $dumpvars(0, top_tb);
  end

  // circuit instance
  top dut (
    .a(in_tb[0]),
    .b(in_tb[1]),
    .c(in_tb[2]),
    .d(in_tb[3]),
    .hex0(out_tb)
  );

  // input stimuli
  integer i;
  initial begin 
    $display(" > Simulating: top...");
    $display("   \033[1;35mTime  | DCBA | GFEDCBA\033[0;0m");
    for (i=0; i<16; i++) begin
      in_tb = i[3:0]; #10;
    end
    $display(" > Simulation finished!");
    $finish;
  end

  initial begin 
    $monitor(
      "    %03t  | %04b | %07b",
      $time,
      in_tb,
      out_tb
    );
  end

endmodule

