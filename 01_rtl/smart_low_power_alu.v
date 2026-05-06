module smart_low_power_alu(
 input clk,
 input enable,
 input [3:0] A,
 input [3:0] B,
 input [2:0] opcode,

 output [3:0] result_conv,
 output [3:0] result_low,
 output [7:0] power_conv,
 output [7:0] power_low,
 output [7:0] power_saved,
 output [7:0] activity
);

conventional_alu alu1(
 A,
 B,
 opcode,
 result_conv
);

low_power_alu alu2(
 clk,
 enable,
 A,
 B,
 opcode,
 result_low
);

power_estimator p1(
 1'b1,
 power_conv
);

power_estimator p2(
 enable,
 power_low
);

power_reduction pr(
 power_conv,
 power_low,
 power_saved
);

activity_counter ac(
 clk,
 result_low,
 activity
);

endmodule