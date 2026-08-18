<div align="center">

# 8-Bit Synchronous Register — VHDL

A compact digital-design project implementing and simulating an **8-bit rising-edge-triggered register**.

`VHDL` · `Digital Design` · `Sequential Logic` · `Testbench` · `GHDL-compatible workflow`

</div>

## Overview

The design captures an 8-bit input vector on each rising clock edge and exposes the stored value at the output.

```mermaid
flowchart LR
    D[d(7:0)] --> REG[8-bit Register]
    CLK[clk ↑] --> REG
    REG --> Q[q(7:0)]
```

## RTL Behavior

The canonical VHDL implementation is in `registrador8.vhdl`:

```vhdl
if rising_edge(clk) then
    reg <= d;
end if;
```

There is no reset or enable signal in the current design. The output reflects the internal register state.

## Testbench

`registrador8_tb.vhdl` generates a clock with a 20 ns period and applies several 8-bit input patterns, including:

```text
00000000
10101010
11110000
00111100
11001100
```

The stimulus changes once per clock period, allowing the captured output to be inspected in a simulator waveform.

## Repository Structure

```text
FPGAU5C1--Registradores-com-VHDL/
├── registrador8.vhdl       # Canonical VHDL design
├── registrador8_tb.vhdl    # Canonical VHDL testbench
├── registrador8.v          # Historical duplicate containing VHDL syntax
├── registrador8_tb.v       # Historical duplicate testbench
└── README.md
```

### File-extension note

The `.v` files in the repository also contain **VHDL source**, not Verilog. The `.vhdl` files should be treated as the canonical versions. Keeping this distinction explicit avoids misleading language statistics and build assumptions.

## Example Simulation with GHDL

```bash
ghdl -a registrador8.vhdl
ghdl -a registrador8_tb.vhdl
ghdl -e tb_registrador8
ghdl -r tb_registrador8 --wave=registrador8.ghw --stop-time=120ns
```

The waveform can then be inspected with a compatible viewer such as GTKWave.

## Engineering Roadmap

1. remove or rename the historical `.v` duplicates;
2. add a synchronous or asynchronous reset variant;
3. add an enable input;
4. add assertions to the testbench;
5. add automated simulation through GitHub Actions;
6. generate and version a representative waveform screenshot;
7. document synthesis results for a selected FPGA target;
8. expand the project with parameterized register widths.

## Author

**Dyogo Mondego**  
Software Engineer · MSc Student in Computer Science @ IME-USP
