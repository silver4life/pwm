`timescale 1ns / 1ps



module pwm#(parameter bits=8)(
input clk,asreset,
input [bits-1 : 0] duty,
input [ bits-1:0] max_value,
output [bits-1 : 0] q,
output  pwm
    );
reg [bits-1 : 0]q_reg,q_next;
wire enable;
always@(posedge clk, posedge asreset)
begin
if(asreset)
q_reg<='b0;
else
q_reg<=q_next;
end
always@(q_reg)
begin
q_next=q_reg+1;
end
assign q =q_reg ;

assign pwm = q_reg<duty;


endmodule

