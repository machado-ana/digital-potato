/* Lab 05: 3-bit adder */

module adder_3b_tb;
    reg  [2:0] in_a;
    reg  [2:0] in_b;
    reg  cin;
    wire [2:0] sum;
    wire cout;

    // module instance
    adder_3b dut (
        .a  (in_a),
        .b  (in_b),
        .ci (cin),
        .s  (sum),
        .co (cout)
    );

    // waveform file
    initial begin
      $dumpfile("sim/adder_3b_tb.vcd");
      $dumpvars(0, adder_3b_tb);
    end

    // input stimuli
    integer i;
    initial begin
      for (i=0; i<128; i++) begin
        in_a = i[2:0];
        in_b = i[5:3];
        cin = i[6];
        #10;
        $display(
          "   [%0t] In: a = %b; b = %b; ci = %b | Output: s = %b; co = %b",
          $time, in_a, in_b, cin, sum, cout
        );
      end
    end

endmodule
