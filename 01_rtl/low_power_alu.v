module low_power_alu(
 input clk,
 input enable,
 input [3:0] A,
 input [3:0] B,
 input [2:0] opcode,
 output reg [3:0] result
);

wire gated_clk;

clock_gating cg(clk, enable, gated_clk);

always @(posedge gated_clk) begin
 case(opcode)
 3'b000: result <= A + B;
 3'b001: result <= A - B;
 3'b010: result <= A & B;
 3'b011: result <= A | B;
 3'b100: result <= A ^ B;
 3'b101: result <= A << 1;
 3'b110: result <= A >> 1;
 3'b111: result <= (A > B) ? 4'b0001 : 4'b0000;
 default: result <= 4'b0000;
 endcase
end

endmodule