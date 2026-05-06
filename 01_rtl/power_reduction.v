module power_reduction(
 input [7:0] power_conv,
 input [7:0] power_low,
 output [7:0] power_saved
);

assign power_saved = power_conv - power_low;

endmodule