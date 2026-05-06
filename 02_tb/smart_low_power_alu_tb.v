`timescale 1ns/1ps

module smart_low_power_alu_tb;

reg clk;
reg enable;
reg [3:0] A,B;
reg [2:0] opcode;

wire [3:0] result_conv;
wire [3:0] result_low;
wire [7:0] power_conv;
wire [7:0] power_low;
wire [7:0] power_saved;
wire [7:0] activity;

smart_low_power_alu uut(
 .clk(clk),
 .enable(enable),
 .A(A),
 .B(B),
 .opcode(opcode),
 .result_conv(result_conv),
 .result_low(result_low),
 .power_conv(power_conv),
 .power_low(power_low),
 .power_saved(power_saved),
 .activity(activity)
);

always #5 clk = ~clk;

initial begin

 $dumpfile("dump.vcd");
 $dumpvars(0, smart_low_power_alu_tb);

 clk = 0;
 enable = 1;

 A = 4'b0011;
 B = 4'b0001;

 opcode = 3'b000; #10;
 opcode = 3'b001; #10;
 opcode = 3'b010; #10;
 opcode = 3'b011; #10;
 opcode = 3'b100; #10;

 enable = 0;
 opcode = 3'b000; #10;

 $finish;
end

endmodule