/* Assignment 02: priority encoder */

module priority_encoder_tb;
  reg  [3:0] in_tb;
  wire [2:0] out_tb;

  // waveform file
  initial begin
    $dumpfile("sim/priority_encoder_tb.vcd");
    $dumpvars(0, priority_encoder_tb);
  end

  // circuit instance
  priority_encoder dut (
    .a(in_tb[0]),
    .b(in_tb[1]),
    .c(in_tb[2]),
    .d(in_tb[3]),
    .x(out_tb[2]),
    .y(out_tb[1]),
    .z(out_tb[0])
  );

  // input stimuli
  integer i;
  initial begin 
    $display(" > Simulating: priority encoder...");
    $display("   \033[1;35mTime  | DCBA | XYZ\033[0;0m");
    for (i=0; i<16; i++) begin 
      in_tb = i[3:0]; #10;
    end
    $display(" > Simulation finished!");
    $finish;
  end

  initial begin 
    $monitor(
      "    %03t  | %04b | %03b",
      $time,
      in_tb,
      out_tb
    );
  end

endmodule

