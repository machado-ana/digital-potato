/* Assignment 02: hexadecimal decoder */

module hex_decoder_tb; 
  reg  [2:0] in_tb;
  wire [6:0] out_tb;

  // waveform file
  initial begin
    $dumpfile("sim/hex_decoder_tb.vcd");
    $dumpvars(0, hex_decoder_tb);
  end

  // circuit instance
  hex_decoder dut (
    .c(in_tb[2]),
    .b(in_tb[1]),
    .a(in_tb[0]),
    .hex0(out_tb)
  );

  // input stimuli
  initial begin 
    $display(" > Simulating: decoder...");
    $display("   \033[1;35mTime  | CBA | GFEDCBA\033[0;0m");
    in_tb = 3'b000; #10;
    in_tb = 3'b001; #10;
    in_tb = 3'b110; #10;
    in_tb = 3'b011; #10;
    in_tb = 3'b101; #10;
    $display(" > Simulation finished!");
    $finish;
  end

  initial begin 
    $monitor(
      "    %03t  | %03b | %07b",
      $time,
      in_tb,
      out_tb
    );
  end

endmodule

