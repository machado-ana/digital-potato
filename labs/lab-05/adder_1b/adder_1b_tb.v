/* Lab 05: 1-bit adder */

`timescale 1ns/1ps
module adder_1b_tb;
    reg  a_tb;
    reg  b_tb;
    reg  ci_tb;
    wire s_tb;
    wire co_tb;

    // module instance
    adder_1b dut (
      .a  (a_tb),
      .b  (b_tb),
      .ci (ci_tb),
      .s  (s_tb),
      .co (co_tb)
    );

    // waveform file
    initial begin
      $dumpfile("sim/adder_1b_tb.vcd");
      $dumpvars(0, adder_1b_tb);
    end

    // input stimuli
    integer i;
    initial begin
      $display(" > Starting simulation...");
      for (i=0; i<8; i++) begin
        a_tb = i[2];
        b_tb = i[1];
        ci_tb = i[0];
        #10;
        $display(
          "   [%0t] In: a = %b; b = %b; ci = %b | Output: s = %b; co = %b",
          $time, a_tb, b_tb, ci_tb, s_tb, co_tb
        );
      end
      $display(" > Simulation finished!");
      $finish;
    end

endmodule
