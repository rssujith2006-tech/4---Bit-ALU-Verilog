`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 14:15:14
// Design Name: 
// Module Name: full_adder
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


module rc(input [3:0]a, b, input c, output reg [3:0]sum, output reg carry);

reg w1,w2,w3;

always@(*)
begin

sum[0]= a[0]^b[0]^c;
w1=(a[0]&b[0]) | (a[0]&c) | (b[0]&c);

sum[1]= a[1]^b[1]^w1;
w2=(a[1]&b[1]) | (a[1]&w1) | (b[1]&w1);

sum[2]= a[2]^b[2]^w2;
w3=(a[2]&b[2]) | (a[2]&w2) | (b[2]&w2);

sum[3]= a[3]^b[3]^w3;
carry=(a[3]&b[3]) | (a[3]&w3) | (b[3]&w3);

end
endmodule