module alu_8bit (
  input  [7:0] a,
  input  [7:0] b,
  input  [2:0] alu_ctrl,
  output [7:0] alu_out,
  output       carry_out,
  output       zero
);
  wire [7:0] sum, sub, bitw_and, bitw_or, bitw_xor, bitw_nand, bitw_nor, slt;
  wire       sum_cout, sub_cout;
  wire       slt_result;

  parallel_adder_8bit add_inst (
    .a(a), .b(b), .cin(1'b0), .sum(sum), .cout(sum_cout)
  );

  parallel_adder_8bit sub_inst (
    .a(a), .b(~b), .cin(1'b1), .sum(sub), .cout(sub_cout)
  );

  assign bitw_and  = a & b;
  assign bitw_or   = a | b;
  assign bitw_xor  = a ^ b;
  assign bitw_nand = ~bitw_and;
  assign bitw_nor  = ~bitw_or;

  assign slt_result = (a[7] ^ b[7]) ? a[7] : sub[7];
  assign slt        = {7'b0000000, slt_result};

  mux_8bit mux (
    .i0(sum),
    .i1(sub),
    .i2(bitw_and),
    .i3(bitw_or),
    .i4(bitw_xor),
    .i5(bitw_nand),
    .i6(bitw_nor),
    .i7(slt),
    .sel(alu_ctrl),
    .out(alu_out)
  );

  assign carry_out = (alu_ctrl == 3'b000) ? sum_cout
                   : (alu_ctrl == 3'b001) ? sub_cout
                   : 1'b0;

  assign zero = ~|alu_out;
endmodule
