module mux_8bit (
  input  [7:0] i0,
  input  [7:0] i1,
  input  [7:0] i2,
  input  [7:0] i3,
  input  [7:0] i4,
  input  [7:0] i5,
  input  [7:0] i6,
  input  [7:0] i7,
  input  [2:0] sel,
  output [7:0] out
);
  assign out = ({8{sel == 3'b000}} & i0)
             | ({8{sel == 3'b001}} & i1)
             | ({8{sel == 3'b010}} & i2)
             | ({8{sel == 3'b011}} & i3)
             | ({8{sel == 3'b100}} & i4)
             | ({8{sel == 3'b101}} & i5)
             | ({8{sel == 3'b110}} & i6)
             | ({8{sel == 3'b111}} & i7);
endmodule
