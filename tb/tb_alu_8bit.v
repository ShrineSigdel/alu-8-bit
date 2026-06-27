`timescale 1ns / 1ps

module tb_alu_8bit;
  reg  [7:0] a;
  reg  [7:0] b;
  reg  [2:0] alu_ctrl;
  wire [7:0] alu_out;
  wire       carry_out;
  wire       zero;

  alu_8bit uut (
    .a(a), .b(b),
    .alu_ctrl(alu_ctrl),
    .alu_out(alu_out),
    .carry_out(carry_out),
    .zero(zero)
  );

  initial begin
    $dumpfile("sim/tb_alu_8bit.vcd");
    $dumpvars(0, tb_alu_8bit);

    // addition
    a = 8'd147;  b = 8'd115;  alu_ctrl = 3'b000; #10;

    // subtraction
    a = 8'd50;  b = 8'd20;  alu_ctrl = 3'b001; #10;

    // subtraction ( test zero flag )
    a = 8'd20;  b = 8'd20;  alu_ctrl = 3'b001; #10;

    // AND
    a = 8'b10101010; b = 8'b11110000; alu_ctrl = 3'b010; #10;

    // OR
    a = 8'b10101010; b = 8'b11110000; alu_ctrl = 3'b011; #10;

    // XOR
    a = 8'b10101010; b = 8'b11110000; alu_ctrl = 3'b100; #10;

    // NAND
    a = 8'hF0;       b = 8'h00;       alu_ctrl = 3'b101; #10;

    // NOR
    a = 8'h81;       b = 8'h00;       alu_ctrl = 3'b110; #10;

    // SLT
    a = 8'd03;       b = 8'd05;       alu_ctrl = 3'b111; #10;

    $finish;
  end
endmodule
