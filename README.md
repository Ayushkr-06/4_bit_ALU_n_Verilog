# 4-Bit ALU in Verilog 

A combinational **4-bit Arithmetic Logic Unit (ALU)** designed and verified in Verilog/SystemVerilog using **Icarus Verilog 12.0** and **EPWave** on EDA Playground. It supports arithmetic (two's complement addition and subtraction), bitwise logic, and shift operations selected via a 3-bit opcode, along with **Zero**, **Carry**, and **Overflow** status flags.

## Repository Structure
- `alu_4bit/design.sv` — 4-bit ALU RTL (`case` statement on `opcode[2:0]`, latch-free combinational defaults)
- `alu_4bit/testbench.sv` — Directed testbench covering all operations and flag edge cases
- `alu_4bit/waveform_alu_4bit.png` — EPWave simulation capture (`0ps` to `110,000ps`)
- **EDA Playground:** `https://edaplayground.com/x/jB9K`

## 3-Bit Opcode Table

| `opcode[2:0]` | Operation | Expression | Flags Affected |
| :--- | :--- | :--- | :--- |
| `000` | **ADD** | `a + b` | Zero, Carry, Overflow |
| `001` | **SUB** (2's comp) | `a + (~b) + 1` | Zero, Carry, Overflow |
| `010` | **AND** | `a & b` | Zero |
| `011` | **OR** | `a \| b` | Zero |
| `100` | **XOR** | `a ^ b` | Zero |
| `101` | **SHL** (Shift Left) | `a << 1` | Zero, Carry (`a[3]`) |
| `110` | **SHR** (Shift Right) | `a >> 1` | Zero, Carry (`a[0]`) |
| `111` | **Unused / NOP** | `4'b0000` | Zero |

## Block Diagram

               a[3:0]                       b[3:0]
                 │                            │
         ┌───────┴───────┐            ┌───────┴───────┐
         ▼               ▼            ▼               │
   ┌───────────┐   ┌───────────┐   ┌───────────┐      │
   │  Shifter  │   │   Logic   │   │ Adder /   │◄─────┘
   │ (SHL/SHR) │   │(AND/OR/XOR)   │ Subtractor│
   └─────┬─────┘   └─────┬─────┘   │ (2's Comp)│
         │               │         └─────┬─────┘
         │               │               │
         └──────────┐    │    ┌──────────┘
                    ▼    ▼    ▼
                 ┌───────────────┐
  opcode[2:0] ──►│  8:1 MUX      │
                 │ (case block)  │
                 └───────┬───────┘
                         │
            ┌────────────┼────────────┬─────────────┐
            ▼            ▼            ▼             ▼
      result[3:0]      zero         carry       overflow
                    (result==0)  (ADD/SUB/SH)  (Signed A/S)
