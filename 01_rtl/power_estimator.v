module power_estimator(
 input activity,
 output reg [7:0] power
);

always @(*) begin
 if(activity)
  power = 8'd85;
 else
  power = 8'd42;
end

endmodule