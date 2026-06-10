# Half Adder — Verilog HDL

A 1-bit Half Adder designed and simulated in Verilog HDL using EDA Playground (Icarus Verilog).  
This is a foundational combinational logic circuit that adds two single bits and produces a **Sum** and a **Carry** output.

---

## What is a Half Adder?

A Half Adder takes **two 1-bit binary inputs (A and B)** and produces:
- **Sum** — the result of A XOR B
- **Carry** — the result of A AND B

It is called a *half* adder because it cannot handle a carry-in from a previous stage.  
Two half adders combined form a **Full Adder**.

---

## Truth Table

| A | B | Sum (A⊕B) | Carry (A·B) |
|---|---|-----------|-------------|
| 0 | 0 |     0     |      0      |
| 0 | 1 |     1     |      0      |
| 1 | 0 |     1     |      0      |
| 1 | 1 |     0     |      1      |

---

## Logic Equations

```
Sum   = A XOR B  →  A ⊕ B
Carry = A AND B  →  A · B
```

---

## Project Structure

```
half-adder-verilog/
├── src/
│   └── half_adder.v       # Design file
├── tb/
│   └── tb.v               # Testbench file
├── docs/
│   └── waveform.png       # Simulation waveform screenshot
└── README.md
```

---

## Design Code — `src/half_adder.v`

```verilog
module half_adder(
  input  a, b,
  output sum, carry
);
  assign sum   = a ^ b;   // XOR gate → gives the Sum
  assign carry = a & b;   // AND gate → gives the Carry
endmodule
```

### Code explanation

| Line | What it does |
|------|-------------|
| `module half_adder(...)` | Declares the module with its port list |
| `input a, b` | Two 1-bit inputs |
| `output sum, carry` | Two 1-bit outputs |
| `assign sum = a ^ b` | Continuous assignment — XOR of a and b gives the sum |
| `assign carry = a & b` | Continuous assignment — AND of a and b gives the carry |
| `endmodule` | Closes the module definition |

---

## Testbench — `tb/tb.v`

```verilog
module tb;
  reg  a, b;
  wire sum, carry;

  // Instantiate the design
  half_adder uut(.a(a), .b(b), .sum(sum), .carry(carry));

  initial begin
    $dumpfile("dump.vcd");   // Enable waveform dump
    $dumpvars(0, tb);

    // Apply all 4 input combinations
    a=0; b=0; #10;
    a=0; b=1; #10;
    a=1; b=0; #10;
    a=1; b=1; #10;

    $finish;
  end

  // Print output whenever signals change
  initial
    $monitor("a=%b  b=%b  |  sum=%b  carry=%b", a, b, sum, carry);
endmodule
```

### Testbench explanation

| Part | What it does |
|------|-------------|
| `reg a, b` | Registers to drive inputs (can be assigned in `initial`) |
| `wire sum, carry` | Wires to observe outputs |
| `half_adder uut(...)` | Creates an instance of the design under test |
| `$dumpfile / $dumpvars` | Enables waveform output for EPWave viewer |
| `#10` | Waits 10 time units before applying next input |
| `$monitor` | Automatically prints whenever any signal changes |
| `$finish` | Ends the simulation |

---

## Simulation Output

```
a=0  b=0  |  sum=0  carry=0
a=0  b=1  |  sum=1  carry=0
a=1  b=0  |  sum=1  carry=0
a=1  b=1  |  sum=0  carry=1
```

All four combinations match the truth table — design verified.

---

## How to Simulate on EDA Playground

1. Go to [edaplayground.com](https://edaplayground.com) and sign in
2. Paste `half_adder.v` into the **Design** panel (left)
3. Paste `tb.v` into the **Testbench** panel (right)
4. Under **Tools & Simulators**, select `Icarus Verilog 0.9.7`
5. Check **Open EPWave after run**
6. Click **Run** — verify output in the log and waveform viewer

---

## Key Concepts Covered

- Verilog `module` and port declaration
- `assign` statements for combinational logic
- XOR and AND gate-level implementation
- Testbench writing with `$monitor`, `$dumpfile`, `$dumpvars`
- Functional verification using simulation waveforms

---

## Tools Used

| Tool | Purpose |
|------|---------|
| EDA Playground | Online simulation environment |
| Icarus Verilog 0.9.7 | Verilog simulator |
| EPWave | Waveform viewer |

---

## Author

**Dikshitha M**  
B.E. Electronics & Communication Engineering  
Mysuru Royal Institute of Technology, Mysuru (2026)  
📧 dikshitharanu@gmail.com

---
*Part of my VLSI & RTL Design portfolio. More projects coming soon.*
