# Synchronous 4-Bit ALU on IHP SG13G2 (SMACD 2027)

An open-source, fully verified synchronous 4-bit Arithmetic Logic Unit (ALU) implemented from RTL to GDSII using **LibreLane** and the **IHP SG13G2** open-source 130 nm BiCMOS PDK for the **SMACD 2027 Open-Source Design Challenge**.

## Architecture & Supported Operations

The ALU features registered outputs (`result`, `zero`, `carry`, `overflow`, `negative`) with active-low asynchronous reset (`rst_n`) and supports 8 operations selected via `opcode[2:0]`:

| Opcode | Operation | Description |
| :--- | :--- | :--- |
| `000` | `ADD` | 4-bit addition (`A + B`) with Carry & Signed Overflow |
| `001` | `SUB` | 4-bit subtraction (`A - B`) with Borrow & Signed Overflow |
| `010` | `AND` | Bitwise `A & B` |
| `011` | `OR` | Bitwise `A \| B` |
| `100` | `XOR` | Bitwise `A ^ B` |
| `101` | `NOT` | Bitwise `~A` |
| `110` | `SHL` | Logical shift left by 1 (MSB shifted to Carry) |
| `111` | `SHR` | Logical shift right by 1 (LSB shifted to Carry) |

## Implementation & Signoff Results

| Metric | Value |
| :--- | :--- |
| **PDK** | IHP `ihp-sg13g2` (Commit: `141fa84d3efdc1e6e65236e1896f7f1b0ed2bc02`) |
| **Toolchain** | `IIC-OSIC-TOOLS` (LibreLane, Yosys, OpenROAD, KLayout, Magic, Netgen, Icarus Verilog) |
| **Die Area** | 6,351.65 µm² (~0.0064 mm²) |
| **Standard Cells** | 143 cells (51.5% core utilization) |
| **Target Clock Period** | 10.0 ns (100 MHz) |
| **Worst Setup Slack** | +5.87 ns (~242 MHz $f_{max}$) |
| **Worst Hold Slack** | +1.82 ns |
| **Estimated Total Power** | 0.119 mW |
| **KLayout DRC / Magic DRC** | 0 / 0 errors |
| **Netgen LVS** | 0 errors |
| **Verification** | 10/10 RTL tests & 10/10 post-layout gate-level tests passed |

## Visual Verification & Layout

### Functional Simulation Waveforms (GTKWave)
![GTKWave Waveforms](images/waveforms.png)

### Final GDSII Layout (KLayout — IHP SG13G2)
![KLayout GDSII Layout](images/layout_gds.png)

## Repository Structure

* `src/alu_4bit.v` — Synthesizable Verilog RTL
* `tb/tb_alu_4bit.v` — Self-checking testbench (10 test cases)
* `config.json` — LibreLane RTL-to-GDS configuration
* `gds/` — Final GDSII layout (`alu_4bit.gds`) and synthesized netlist (`alu_4bit.nl.v`)
* `reports/` — Signoff DRC, LVS, and `metrics.json` reports
* `Makefile` — One-command simulation, build, and reproduction script

## Quick Reproduction

Inside the `IIC-OSIC-TOOLS` container with `ihp-sg13g2` activated (`sak-pdk ihp-sg13g2`):

```bash
make sim        # Run pre-synthesis RTL simulation
make build      # Run full LibreLane RTL-to-GDS flow
make gls        # Run post-layout gate-level simulation
make reproduce  # Run all of the above in sequence
```

```bash
make sim        # Run pre-synthesis RTL simulation
make build      # Run full LibreLane RTL-to-GDS flow
make gls        # Run post-layout gate-level simulation
make reproduce  # Run all of the above in sequence
```

## License
* **Hardware & Code:** Apache-2.0 (`LICENSE`)
* **Documentation & Signoff Reports:** CC-BY-4.0

### Final GDSII Layout (KLayout - IHP SG13G2)
![KLayout GDSII Layout](images/layout_gds.png)
