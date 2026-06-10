// Half Adder - Testbench
// Author  : Dikshitha M
// Tool    : EDA Playground (Icarus Verilog 0.9.7)
// Description : Applies all 4 input combinations and verifies output

module tb;

  // Declare inputs as reg (driven by initial block)
  reg a, b;

  // Declare outputs as wire (observed from design)
  wire sum, carry;

  // Instantiate the half adder design
  half_adder uut (
    .a     (a),
    .b     (b),
    .sum   (sum),
    .carry (carry)
  );

  // Waveform dump for EPWave viewer
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
  end

  // Apply all 4 input combinations
  initial begin
    a = 0; b = 0; #10;   // Case 1: 0+0 → sum=0, carry=0
    a = 0; b = 1; #10;   // Case 2: 0+1 → sum=1, carry=0
    a = 1; b = 0; #10;   // Case 3: 1+0 → sum=1, carry=0
    a = 1; b = 1; #10;   // Case 4: 1+1 → sum=0, carry=1
    $finish;
  end

  // Print output whenever any signal changes
  initial begin
    $monitor("Time=%0t | a=%b  b=%b  |  sum=%b  carry=%b",
              $time, a, b, sum, carry);
  end

endmodule
