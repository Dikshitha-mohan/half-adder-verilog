// Half Adder - Design File
// Author  : Dikshitha M
// Tool    : EDA Playground (Icarus Verilog 0.9.7)
// Description : 1-bit half adder using XOR and AND gates

module half_adder(
  input  a,      // 1-bit input A
  input  b,      // 1-bit input B
  output sum,    // Sum output    = A XOR B
  output carry   // Carry output  = A AND B
);

  assign sum   = a ^ b;   // XOR gate
  assign carry = a & b;   // AND gate

endmodule
