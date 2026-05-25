# Project 1: 1-Bit Full Adder & 4-Bit Ripple Carry Adder

Verilog implementation of a 1-bit Full Adder and a 4-bit Ripple Carry Adder (RCA)
designed and simulated as part of CSE320 (Digital Logic / FPGA Design).

## Files
| File | Description |
|------|-------------|
| `full_adder.v` | 1-bit Full Adder using gate-level Boolean logic (XOR, AND, OR) |
| `full_adder_tb.v` | Testbench — simulates all 8 input combinations |
| `rca.v` | 4-bit RCA built by chaining 4 full adder instances |
| `rca_tb.v` | Testbench — verifies 7 input combinations for the RCA |

## How It Works
- **Full Adder:** S = A ⊕ B ⊕ Cin | Cout = (A·B) + (Cin·(A⊕B))
- **RCA:** Chains FA0→FA1→FA2→FA3, passing carry out of each stage into the next
- Output Y = {C4, S3, S2, S1, S0} (5-bit result)

## Tools Used
- Icarus Verilog (simulation)
- AMD Vivado (synthesis & FPGA implementation)
- Target Board: Xilinx XC7A100TCSG324-1 (Artix-7)

## How to Simulate (Icarus Verilog)
```bash
iverilog -o full_adder_sim full_adder.v full_adder_tb.v && vvp full_adder_sim
iverilog -o rca_sim rca.v full_adder.v rca_tb.v && vvp rca_sim
```
