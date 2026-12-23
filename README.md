\# FPGA-Based DDS Function Generator



\## Overview



This project implements a programmable sine wave generator using Direct Digital Synthesis (DDS) on an Artix-7 FPGA. The design uses a 32-bit phase accumulator, a 12-bit sine lookup table, and a first-order Delta-Sigma Digital-to-Analog Converter (DAC) to generate a single-bit pulse-density-modulated output.



The design is developed in Verilog HDL and verified through behavioral simulation, synthesis, implementation, and static timing analysis using AMD Xilinx Vivado 2024.2.



\## Key Features



\- 32-bit phase accumulator

\- Programmable frequency tuning word

\- 1024 × 12-bit sine lookup table

\- First-order Delta-Sigma DAC

\- Single-bit pulse-density-modulated output

\- RC low-pass filter model for waveform reconstruction

\- 100 MHz system clock

\- Approximately 0.02328 Hz theoretical frequency resolution

\- Resource-efficient FPGA architecture



\## System Architecture



```text

Frequency Tuning Word (M)

&#x20;         |

&#x20;         v

32-bit Phase Accumulator

&#x20;         |

&#x20;         v

10-bit ROM Address

&#x20;         |

&#x20;         v

1024 x 12-bit Sine ROM

&#x20;         |

&#x20;         v

&#x20;   Sample Register

&#x20;         |

&#x20;         v

First-Order Delta-Sigma DAC

&#x20;         |

&#x20;         v

&#x20; Single-Bit Output

&#x20;         |

&#x20;         v

&#x20;RC Low-Pass Filter

&#x20;         |

&#x20;         v

&#x20;Reconstructed Sine Wave

```



\## Working Principle



The phase accumulator increments by the frequency tuning word M on every rising edge of the system clock. The ten most significant bits of the accumulator address a sine lookup table containing 1024 precomputed amplitude samples.



The resulting 12-bit amplitude samples are passed to a first-order Delta-Sigma modulator, which converts them into a single-bit pulse-density-modulated signal. A behavioral RC low-pass filter reconstructs the sine waveform during simulation.



\## Frequency Calculation



The DDS output frequency is determined by:



```math

f\_{out} = \\frac{M \\times f\_{clk}}{2^{32}}

```



For a system clock frequency of 100 MHz and a desired output frequency of 1 kHz:



```math

M = \\frac{1000 \\times 2^{32}}{100 \\times 10^6}

\\approx 42950

```



The theoretical frequency resolution is:



```math

\\Delta f = \\frac{100 \\times 10^6}{2^{32}}

\\approx 0.02328\\ Hz

```



\## Design Specifications



| Parameter | Specification |

|---|---|

| Target FPGA | Artix-7 |

| HDL | Verilog |

| Development Tool | Vivado 2024.2 |

| System Clock | 100 MHz |

| Phase Accumulator | 32-bit |

| ROM Address Width | 10-bit |

| Sine ROM Depth | 1024 samples |

| Amplitude Resolution | 12-bit |

| DAC Architecture | First-order Delta-Sigma |

| Simulated Output Frequency | Approximately 1 kHz |

| Frequency Resolution | 0.02328 Hz |

| Simulation Duration | 4 ms |



\## Simulation Results



The design was simulated using the Vivado XSim simulator with a 100 MHz clock and a frequency tuning word of 42950.



The reconstructed output exhibits approximately four sine wave cycles over a simulation duration of 4 ms, consistent with the expected output frequency of 1 kHz.



!\[Sine Wave Simulation](docs/sine\_waveform.png)



\## RTL Architecture



The elaborated RTL schematic illustrates the phase accumulator, sine ROM, pipeline registers, and Delta-Sigma accumulator.



!\[RTL Schematic](docs/rtl\_schematic.png)



\## Synthesized Design



The Verilog design is mapped onto FPGA-specific logic resources, including lookup tables, flip-flops, carry-chain logic, and Block RAM.



!\[Synthesized Schematic](docs/synthesized\_schematic.png)



\## FPGA Resource Utilization



| Resource | Used | Available | Utilization |

|---|---:|---:|---:|

| Slice LUTs | 76 | 20,800 | 0.37% |

| Slice Registers | 57 | 41,600 | 0.14% |

| Block RAM Tiles | 0.5 | 50 | 1.00% |

| Bonded I/O | 34 | 210 | 16.19% |

| BUFGCTRL | 1 | 32 | 3.13% |



The synthesis results demonstrate a compact architecture with low logic and memory utilization.



\## Timing Analysis



The design was implemented with a clock period constraint of 10 ns, corresponding to 100 MHz.



| Timing Parameter | Result |

|---|---:|

| Worst Negative Slack (WNS) | +5.476 ns |

| Total Negative Slack (TNS) | 0.000 ns |

| Worst Hold Slack (WHS) | +0.219 ns |

| Total Hold Slack (THS) | 0.000 ns |

| Worst Pulse Width Slack | +4.500 ns |

| Failing Endpoints | 0 |



All specified timing constraints were satisfied.



!\[Timing Summary](docs/timing\_summary.png)



Detailed reports are available in the `docs` directory.



\## Repository Structure



```text

FPGA-DDS-Function-Generator/

├── rtl/

│   └── design.v

├── sim/

│   ├── testbench.v

│   └── sine\_waveform.wcfg

├── mem/

│   └── sine.mem

├── scripts/

│   └── generator.py

├── constraints/

│   └── timing.xdc

├── docs/

├── .gitignore

└── README.md

```



\## Reproducing the Project



1\. Clone this repository.

2\. Open Vivado 2024.2 and create a new RTL project targeting an Artix-7 FPGA.

3\. Add `rtl/design.v` and `mem/sine.mem` as design sources.

4\. Add `sim/testbench.v` as a simulation source.

5\. Set `sinegen\_tb` as the simulation top module.

6\. Run behavioral simulation for 4 ms.

7\. Display `v\_out\_mv` using the analog waveform style and unsigned decimal radix.

8\. Add `constraints/timing.xdc` for synthesis and implementation.

9\. Set `sinegen` as the synthesis top module.

10\. Run synthesis, implementation, and timing analysis.



\## Tools and Technologies



\- AMD Xilinx Vivado 2024.2

\- Verilog HDL

\- Python

\- Vivado XSim

\- Git and GitHub

\- Artix-7 FPGA architecture



\## Future Enhancements



\- Verification across multiple output frequencies

\- Square, triangular, and sawtooth waveform generation

\- Programmable amplitude and phase control

\- FFT-based spectral analysis

\- UART-based frequency configuration

\- Physical FPGA deployment and analog output measurement



\## Project Status



\- \[x] DDS RTL design

\- \[x] Sine lookup table generation

\- \[x] Behavioral simulation

\- \[x] Sine waveform reconstruction in simulation

\- \[x] FPGA synthesis

\- \[x] Resource utilization analysis

\- \[x] FPGA implementation

\- \[x] Static timing analysis

\- \[ ] Physical FPGA testing



The current design has been simulation-verified, synthesized, and implemented in Vivado. Physical hardware validation and board-specific I/O constraints are planned for future development.

