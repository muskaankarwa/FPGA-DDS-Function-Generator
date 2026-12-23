# FPGA-Based DDS Function Generator

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue) ![Vivado](https://img.shields.io/badge/Vivado-2024.2-orange) ![FPGA](https://img.shields.io/badge/FPGA-Artix--7-green)

## Overview

A programmable sine wave generator based on Direct Digital Synthesis (DDS), designed in Verilog for an Artix-7 FPGA. The architecture combines a 32-bit phase accumulator, a sine lookup table and a first-order delta-sigma modulator to produce a single-bit pulse-density-modulated output.

The design has been verified through behavioral simulation, synthesis, implementation and static timing analysis in Vivado 2024.2. Analog waveform reconstruction is modeled in the testbench; physical hardware validation is pending.

## Key Features

- 32-bit phase accumulator with programmable frequency tuning word
- 1024 × 12-bit sine lookup table
- First-order delta-sigma DAC architecture
- 100 MHz system clock
- Theoretical frequency resolution of 0.02328 Hz
- Behavioral RC low-pass filter for waveform reconstruction
- Resource-efficient FPGA implementation

## System Architecture

```mermaid
flowchart TD
    M[Frequency tuning word M] --> P[32-bit phase accumulator]
    P --> A[10 most significant bits]
    A --> R[1024 x 12-bit sine ROM]
    R --> S[Sample register]
    S --> D[First-order delta-sigma modulator]
    D --> O[Single-bit PDM output]
    O --> F[RC low-pass filter model]
    F --> V[Reconstructed sine wave]
```

The phase accumulator advances by the tuning word on every rising clock edge. Its ten most significant bits address the sine ROM. The resulting amplitude samples are registered and converted into a single-bit pulse-density stream. The simulated low-pass filter reconstructs the waveform.

## Frequency Calculation

$$
f_{out}=\frac{M f_{clk}}{2^{32}}
$$

For a 100 MHz clock and a desired output of 1 kHz:

$$
M=\frac{1000\times 2^{32}}{100\times10^6}\approx42950
$$

The theoretical frequency resolution is:

$$
\Delta f=\frac{100\times10^6}{2^{32}}\approx0.02328\ \text{Hz}
$$

## Design Specifications

| Parameter | Specification |
|---|---|
| Target FPGA | Artix-7 |
| HDL | Verilog |
| Development tool | Vivado 2024.2 |
| System clock | 100 MHz |
| Phase accumulator | 32 bits |
| ROM address width | 10 bits |
| Sine ROM | 1024 × 12 bits |
| DAC | First-order delta-sigma |
| Simulated output | Approximately 1 kHz |
| Simulation duration | 4 ms |

## Simulation Results

With a tuning word of 42950, the reconstructed output exhibits approximately four sine wave cycles over 4 ms, consistent with a 1 kHz output.

![Sine waveform](docs/sine_waveform.png)

## RTL Architecture

![RTL schematic](docs/rtl_schematic.png)

## Synthesized Design

![Synthesized schematic](docs/synthesized_schematic.png)

## FPGA Resource Utilization

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Slice LUTs | 76 | 20,800 | 0.37% |
| Slice registers | 57 | 41,600 | 0.14% |
| Block RAM tiles | 0.5 | 50 | 1.00% |
| Bonded I/O | 34 | 210 | 16.19% |
| BUFGCTRL | 1 | 32 | 3.13% |

## Timing Analysis

The implemented design satisfies the specified 10 ns clock constraint (100 MHz).

| Parameter | Result |
|---|---:|
| Worst Negative Slack (WNS) | +5.476 ns |
| Total Negative Slack (TNS) | 0.000 ns |
| Worst Hold Slack (WHS) | +0.219 ns |
| Total Hold Slack (THS) | 0.000 ns |
| Worst Pulse Width Slack | +4.500 ns |
| Failing endpoints | 0 |

![Timing summary](docs/timing_summary.png)

External I/O timing and physical board operation have not yet been validated.

## Repository Structure

```text
FPGA-DDS-Function-Generator/
├── rtl/design.v
├── sim/testbench.v
├── sim/sine_waveform.wcfg
├── mem/sine.mem
├── scripts/generator.py
├── constraints/timing.xdc
├── docs/
├── .gitignore
└── README.md
```

## Reproducing the Project

1. Clone the repository and create an RTL project in Vivado 2024.2 targeting the Artix-7 device used in the project (`xc7a35ticsg324-1L`).
2. Add `rtl/design.v` and `mem/sine.mem` as design sources.
3. Add `sim/testbench.v` as a simulation source and set `sinegen_tb` as the simulation top.
4. Run behavioral simulation for 4 ms.
5. Display `v_out_mv` using analog waveform style and unsigned decimal radix.
6. Add `constraints/timing.xdc` and set `sinegen` as the synthesis top.
7. Run synthesis, implementation and timing analysis.

## Future Enhancements

- Multiple-frequency verification
- Square, triangular and sawtooth waveform generation
- Programmable amplitude and phase control
- FFT-based spectral analysis
- UART-based frequency configuration
- Physical FPGA deployment and analog output measurement

## Project Status

- [x] RTL design and sine lookup table generation
- [x] Behavioral simulation and waveform reconstruction
- [x] FPGA synthesis and resource utilization analysis
- [x] FPGA implementation and static timing analysis
- [ ] Physical FPGA testing
