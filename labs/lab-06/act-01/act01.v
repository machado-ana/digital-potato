/* Lab 06: act01 - priority encoder */

module act01 (
	input  wire [3:0] in,
	output wire [1:0] out
);

assign out[1] = in[1] & in[0];
assign out[0] = (in[2] & in[0]) | (~in[1] & in[0]);

endmodule
