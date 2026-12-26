
# FPGA-Based Multi-Waveform Function Generator

![HDL](https://img.shields.io/badge/HDL-Verilog-blue)
![Vivado](https://img.shields.io/badge/Vivado-2024.2-orange)
![FPGA](https://img.shields.io/badge/FPGA-Artix--7-green)

A configurable FPGA-based function generator using **Direct Digital Synthesis (DDS)** to generate four waveforms: **Sine, Square, Sawtooth, and Triangle**.

Implemented in Verilog HDL for the **Digilent Arty A7 (Artix-7)** FPGA development board, the design uses a 32-bit phase accumulator, waveform generation logic, and a first-order delta-sigma modulator to produce a single-bit output stream.

---

## 1. Key Features

- Generation of four selectable waveforms: sine, square, sawtooth, and triangle.
- 32-bit phase accumulator for DDS-based frequency control.
- 2-bit waveform selection.
- 1024-entry ROM lookup table for sine wave generation.
- First-order delta-sigma modulation for single-bit output.
- Separate direct digital output for the square wave.
- Functional simulation, synthesis, and timing analysis using AMD Vivado.

## 2. Simulation Results

All four waveforms were simulated and verified using a Verilog testbench.

| `wave_sel` | Waveform |
|:---:|---|
| `00` | Sine |
| `01` | Square |
| `10` | Sawtooth |
| `11` | Triangle |

![Simulation Results - All Four Waveforms](docs/all_waveforms.png)

The testbench also includes an RC filter model to demonstrate the recovery of an approximate analogue waveform from the delta-sigma output stream.

## 3. System Architecture

The design follows a Direct Digital Synthesis architecture.

**Main processing stages:**

1. **Phase Accumulator:** A 32-bit accumulator increments its phase value using the frequency control word `M`.
2. **Waveform Generation:** The phase value is used to generate the selected waveform. Sine generation uses a ROM lookup table, while the other waveforms use phase-based digital logic.
3. **Waveform Selector:** A 2-bit input selects one of the four generated waveforms.
4. **Delta-Sigma Modulator:** Converts the selected 12-bit sample into a single-bit output stream.
5. **Low-Pass Filter:** An external analogue filter can smooth the output stream to recover the waveform.

### Block Diagram

```mermaid
flowchart TD
    A[Clock Input] --> B[32-bit Phase Accumulator]
    M[Frequency Control Word M] --> B
    B --> C[Waveform Generation]
    C --> D[Sine ROM]
    C --> E[Square Generator]
    C --> F[Sawtooth Generator]
    C --> G[Triangle Generator]
    D --> H[2-bit Waveform Selector]
    E --> H
    F --> H
    G --> H
    S[wave_sel] --> H
    H --> I[Delta-Sigma Modulator]
    I --> J[Single-bit Output]
    J --> K[External Low-Pass Filter]
```


### Frequency Control

The output frequency is determined by the 32-bit phase accumulator's tuning word.

![Frequency Calculation](docs/frequency_calculation.png)

Where:

- **M** is the tuning word (frequency control word) that determines the phase increment per clock cycle.
- **f_clk** is the input clock frequency supplied to the FPGA (100 MHz).
- **f_out** is the resulting output waveform frequency.

For a 100 MHz clock and a tuning word of `42950`, the theoretical output frequency is approximately **1000.0076 Hz (1 kHz)**.


## 4. Implementation Results

The design was synthesized using **AMD Vivado 2024.2**. The following results document the synthesized hardware structure, FPGA resource utilization, and timing performance.

### RTL Schematic

The synthesized schematic shows the hardware structure of the complete four-waveform design.

![RTL Schematic](docs/rtl_schematic_all_waveforms.png)

### Resource Utilization

The following report shows the FPGA resources utilized by the synthesized design.

![Resource Utilization](docs/resource_utilization.png)

### Timing Analysis

The timing summary shows the setup, hold, and pulse-width timing results.

All user-specified timing constraints are reported as met, with **zero failing endpoints**.

![Timing Summary](docs/timing_summary.png)

*Note: Resource utilization and timing results are from synthesis. Final implementation, bitstream generation, and physical hardware validation are pending.*

## 5. Repository Structure

```text
FPGA-DDS-Function-Generator/
│
├── rtl/
│   └── design.v
│
├── mem/
│   └── sine.mem
│
├── sim/
│   └── testbench.v
│
├── scripts/
│   └── generator.py
│
├── constraints/
│   └── timing.xdc
│
├── docs/
│   ├── all_waveforms.png
│   ├── rtl_schematic_all_waveforms.png
│   ├── resource_utilization.png
│   ├── timing_summary.png
│   └── [additional reports]
│
└── README.md
```

## 6. Future Enhancements

- **Configurable Frequency Control:** Add physical switches or an external interface to adjust the output frequency.
- **Amplitude Control:** Introduce adjustable waveform amplitude.
- **External DAC Integration:** Explore DAC integration for improved analogue output quality.
- **Hardware Validation:** Complete implementation, bitstream generation, and testing on the Arty A7.
- **Output Analysis:** Evaluate waveform quality and frequency accuracy using an oscilloscope.

---

**Developed using Verilog HDL and AMD Vivado 2024.2.**
