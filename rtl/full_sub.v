`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 14:17:02
// Design Name: 
// Module Name: full_sub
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


module fs(input [3:0]a, b, input c, output reg [3:0]diff, output reg borrow);

reg w1,w2,w3;

always@(*)
begin

diff[0]= a[0]^b[0]^c;
w1=(~a[0]&b[0]) | (~(a[0]^b[0]) &c);

diff[1]= a[1]^b[1]^w1;
w2=(~a[1]&b[1]) | (~(a[1]^b[1]) &w1);

diff[2]= a[2]^b[2]^w2;
w3=(~a[2]&b[2]) | (~(a[2]^b[2]) &w2);

diff[3]= a[3]^b[3]^w3;
borrow=(~a[3]&b[3]) | (~(a[3]^b[3]) &w3);


end

endmodule
