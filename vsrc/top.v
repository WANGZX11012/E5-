module top(in, /*clk,*/ en,  rst, seg0, seg1, seg2);

input en;
input rst;
input [7:0]in;
// input clk;

output [7:0] seg0;
output [7:0] seg1;
output [7:0] seg2;

wire [2:0]y;

prior_encode83 my_encode(
    .x(in),
    .en(en),
    .y(y)
);

wire [7:0] o_seg0;
wire [7:0] o_seg1;
wire [7:0] o_seg2;


seg my_seg(
    .hex0(y[0]),
    .hex1(y[1]),
    .hex2(y[2]),
    // 
    .rst(rst),
    .o_seg0(o_seg0),
    .o_seg1(o_seg1),
    .o_seg2(o_seg2)

);

assign seg0 = o_seg0;
assign seg1 = o_seg1;
assign seg2 = o_seg2;



endmodule