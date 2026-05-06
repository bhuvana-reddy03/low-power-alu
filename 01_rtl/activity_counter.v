module activity_counter(
 input clk,
 input [3:0] result,
 output reg [7:0] activity_count
);

reg [3:0] prev;

always @(posedge clk)
begin
 if(result != prev)
  activity_count <= activity_count + 1;

 prev <= result;
end

endmodule