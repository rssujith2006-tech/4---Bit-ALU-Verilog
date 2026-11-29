`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 14:25:13
// Design Name: 
// Module Name: alu1
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module alu(input [3:0]a,
	input [3:0]b,
	input c,
	input [3:0]opcode,
	output reg [7:0]result,
	output reg carry_borrow
);


wire [3:0]sum, diff, and1, or1, xor1, not1, ls, rs;
wire carry, borrow;
wire [7:0]mul;


rc def(a,b,c,sum,carry);
fs ghi(a,b,c,diff,borrow);
and_result jkl(a,b,and1);
or_result mno(a,b,or1);
xor_result pqr(a,b,xor1);
not_result stu(a, not1);
left_shift vwx(a, ls);
right_shift yz(a,rs);
multiplier wab(a,b,mul);


always@(*)
begin 
case(opcode)
4'b0000: begin
result= {4'b0000,sum};
carry_borrow=carry;
end

4'b0001: begin
 result={4'b0000,diff};
carry_borrow=borrow;
end

4'b0010:begin
 result= {4'b0000, and1};
carry_borrow=0;
end
4'b0011: begin
result= {4'b0000,or1};
carry_borrow=0;
end

4'b0100: begin
result= {4'b0000,xor1};
carry_borrow=0;
end

4'b0101: begin
result= {4'b0000,not1};
carry_borrow=0;
end

4'b0110: begin
result={4'b0000,ls};
carry_borrow=0;
end


4'b0111: begin
result={4'b0000,rs};
carry_borrow=0;
end

4'b1000: begin
result=mul;
carry_borrow=0;
end

default: begin
 result= 8'b00000000;
carry_borrow=0;
end
endcase
end
endmodule
