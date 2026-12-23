/* Lab 08: comp4 */

module comp4_tb;
  reg  [3:0] a_tb;
  reg  [3:0] b_tb;
  wire equal, greater, less;

  // waveform file
  initial begin
    $dumpfile("sim/comp4_tb.vcd");
    $dumpvars(0, comp4_tb);
  end

  // module instance
  comp4 dut (
    .a  (a_tb),
    .b  (b_tb),
    .eq (equal),
    .gt (greater),
    .lt (less)
  );

  initial begin
    $monitor(
      "   [%03t] | %h | %h | %b/%b/%b",
      $time, a_tb, b_tb, equal, greater, less
    );
  end

  initial begin
    $display(" > Lab 08 (comp4): starting simulation...");
    $display("    time | a | b | e/g/l ");

    // --- equality cases ---
    a_tb = 4'h0; b_tb = 4'h0; #10;
    a_tb = 4'hF; b_tb = 4'hF; #10;
    a_tb = 4'hA; b_tb = 4'hA; #10;

    // --- difference decided at bit 3 ---
    a_tb = 4'h8; b_tb = 4'h7; #10;
    a_tb = 4'h7; b_tb = 4'h8; #10;

    // --- difference decided at bit 2 ---
    a_tb = 4'h4; b_tb = 4'h3; #10;
    a_tb = 4'hB; b_tb = 4'hC; #10;

    // --- difference decided at bit 1 ---
    a_tb = 4'h6; b_tb = 4'h5; #10;
    a_tb = 4'h9; b_tb = 4'hA; #10;

    // --- difference decided at bit 0 ---
    a_tb = 4'hD; b_tb = 4'hC; #10;
    a_tb = 4'h2; b_tb = 4'h3; #10;

    // --- extremes ---
    a_tb = 4'h0; b_tb = 4'hF; #10;

    $display(" > Simulation finished!");
    $finish;
  end

 endmodule
