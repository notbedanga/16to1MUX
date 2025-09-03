
# README — Hierarchical 16:1 Multiplexer
**File:** mux16to1.v

## 1. Overview
This design builds a 16-to-1 multiplexer using a hierarchical structural approach.
The 16:1 MUX is constructed from 4:1 MUXes, which are built from 2:1 MUXes implemented at the gate level.

## 2. Code Structure
### Step 1 — 2:1 MUX
module mux2to1(in, sel, out);
    input [1:0] in;
    input sel;
    output out;
    wire t1, t2, t3;

    not G1(t1, sel);
    and G2(t2, t1, in[0]);
    and G3(t3, sel, in[1]);
    or  G4(out, t2, t3);
endmodule

### Step 2 — 4:1 MUX
module mux4to1(in, sel, out);
    input [3:0] in;
    input [1:0] sel;
    output out;
    wire [1:0] t;

    mux2to1 M0(in[1:0], sel[0], t[0]);
    mux2to1 M1(in[3:2], sel[0], t[1]);
    mux2to1 M2(t, sel[1], out);
endmodule

### Step 3 — 16:1 MUX
module mux16to1(in, sel, out);
    input [15:0] in;
    input [3:0] sel;
    output out;
    wire [3:0] t;

    mux4to1 M0(in[3:0], sel[1:0], t[0]);
    mux4to1 M1(in[7:4], sel[1:0], t[1]);
    mux4to1 M2(in[11:8], sel[1:0], t[2]);
    mux4to1 M3(in[15:12], sel[1:0], t[3]);
    mux4to1 M4(t, sel[3:2], out);
endmodule

## 3. How It Works
- Level 1: 8 x mux2to1 → intermediate outputs
- Level 2: 4 x mux4to1 → grouped outputs
- Level 3: Final mux4to1 selects one bit

## 4. Features
- Structural and reusable design
- Predictable hardware hierarchy
- Great for learning modular circuit design

## 5. Usage Example
module tb_mux16to1();
    reg [15:0] in;
    reg [3:0] sel;
    wire out;

    mux16to1 uut(in, sel, out);

    initial begin
        in = 16'b1111_0000_1010_0101;
        sel = 4'd0; #10;
        sel = 4'd7; #10;
        sel = 4'd12; #10;
    end
endmodule

## 6. Pros & Cons
| Pros | Cons |
|------|------|
| Full control over hardware | Longer and more complex code |
| Reusable smaller modules | More wiring needed |
| Predictable synthesis | Harder to debug |
| Good for learning | Less compact than behavioral |
