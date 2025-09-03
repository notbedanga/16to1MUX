
# README — Behavioral 16:1 Multiplexer
**File:** mux16_1.v

## 1. Overview
This is a 16-to-1 multiplexer implemented using a single-line behavioral description.
It directly selects one bit from a 16-bit input bus based on a 4-bit selector.

## 2. Code Structure
module mux16_1(in, sel, out);
    input [15:0] in;
    input [3:0] sel;
    output out;
    assign out = in[sel];
endmodule

## 3. How It Works
- The selector `sel` is used as an index into the input bus.
- The synthesizer automatically generates the 16:1 mux logic internally.
- Example:
    - sel = 4'b0000 -> out = in[0]
    - sel = 4'b0101 -> out = in[5]
    - sel = 4'b1111 -> out = in[15]

## 4. Features
- Behavioral, simple, and compact
- Synthesizable on FPGA/ASIC tools
- Optimized implementation handled by the synthesizer

## 5. Usage Example
module tb_mux16_1();
    reg [15:0] in;
    reg [3:0] sel;
    wire out;

    mux16_1 uut(in, sel, out);

    initial begin
        in = 16'b1011_0101_1100_1110;
        sel = 4'd0; #10;
        sel = 4'd5; #10;
        sel = 4'd15; #10;
    end
endmodule

## 6. Pros & Cons
| Pros | Cons |
|------|------|
| Simple and minimal code | Less control over hardware structure |
| Faster to write & debug | No explicit gate-level view |
| Automatically optimized | Less educational value |
