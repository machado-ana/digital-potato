/* Assignment 01: water tank system */

module tank_system_tb;
    reg  a, b, c, d;
    wire pump_on;

    // waveform file
    initial begin
        $dumpfile("sim/tank_system_tb.vcd");
        $dumpvars(0, tank_system_tb);
    end

    // module instance
    tank_system dut (
        .a (a),
        .b (b),
        .c (c),
        .d (d),
        .s (pump_on)
    );

    // input stimuli
    integer i;
    initial begin
        $display(" > Starting simulation...");
        $display("    Time   |  A B C D  |  Output ");
        for (i=0; i<16; i++) begin
            a = i[3];
            b = i[2];
            c = i[1];
            d = i[0];
            #10;
        end
        $display(" > Simulation finished!");
        $finish;
    end

    // The monitor runs on every change
    initial begin
        $monitor("     %03t   |  %b %b %b %b  |    %b",
                $time, a, b, c, d, pump_on);
    end

endmodule
