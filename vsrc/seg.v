module seg(
  input rst,   //not used

  input hex0, // 修复：分号改为逗号
  input hex1, // 修复：分号改为逗号
  input hex2, // 修复：分号改为逗号

  output [7:0] o_seg0,
  output [7:0] o_seg1,
  output [7:0] o_seg2
);

wire [7:0] segs [7:0];


assign segs[0] = 8'b11111101; // 显示 '0'
assign segs[1] = 8'b01100000; // 显示 '1'
assign segs[2] = 8'b11011010;
assign segs[3] = 8'b11110010;
assign segs[4] = 8'b01100110;
assign segs[5] = 8'b10110110;
assign segs[6] = 8'b10111110;
assign segs[7] = 8'b11100000;


// 逻辑说明：
// hex0 是 1位宽 (0 或 1)。
// 修复：将 1位索引扩展为 3位，例如 {2'b00, hex0}
assign o_seg0 = ~segs[{2'b00, hex0}]; 
assign o_seg1 = ~segs[{2'b00, hex1}];
assign o_seg2 = ~segs[{2'b00, hex2}];

endmodule
