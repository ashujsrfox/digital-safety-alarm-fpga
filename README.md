# Digital Safety Alarm Using Universal Logic Gates (FPGA)

**Course:** CSE 2596 — FPGA Programming for IoT  
**Institution:** ITER, Siksha ‘O’ Anusandhan (Deemed to be University)  
**Group:** 01 | **Section:** 25E1L2  
**Faculty Mentors:** Dr. Biswaranjan Swain & Dr. Anindita Chakraborty  

## Team Members
- Ashutosh Singh (`25E119E55`)
- Kuldeep Kumar Pramanik (`25E119D71`)
- MD. Asif (`25E101A89`)
- Arjun (`25E100A36`)

---

## Project Overview

This project implements a 2-input **Digital Safety Alarm** on the **Vicharak Shrike-Lite** development board (**Renesas ForgeFPGA SLG47910V** + **RP2040**) using **both NOR and NAND universal logic gates** in Verilog HDL.

- **Inputs:** Two tactile push-buttons representing Door (`sw1`) and Window (`sw2`) sensors, wired with `1 kΩ` pull-down resistors.
- **Logic:** Purely combinational RTL (`main.v`) — no clock required:
  - `green_led = ~(sw1 | sw2);` (**2-input NOR** — Safe when both closed)
  - `red_led = ~(green_led & green_led);` (**NAND as NOT** — Alarm when either open)
  - `buzzer = red_led;`
- **Outputs:** Green Safe LED (`330 Ω`), Red Alarm LED (`330 Ω`), and a 30 mm 5 V active piezo buzzer driven via a BC547 NPN transistor (`1 kΩ` base resistor).

## Truth Table

| Door (`sw1`) | Window (`sw2`) | `green_led` (NOR) | `red_led` & `buzzer` (NAND) | Status |
| :---: | :---: | :---: | :---: | :---: |
| `0` (Safe) | `0` (Safe) | `1` (ON) | `0` (OFF) | Safe |
| `0` (Safe) | `1` (Open) | `0` (OFF) | `1` (ON) | Alarm |
| `1` (Open) | `0` (Safe) | `0` (OFF) | `1` (ON) | Alarm |
| `1` (Open) | `1` (Open) | `0` (OFF) | `1` (ON) | Alarm |

## Repository Structure

```text
.
├── README.md                                  # Project overview & evaluation guide
├── src/
│   ├── main.v                                 # Synthesizable Verilog RTL (safety_alarm)
│   └── tb_safety_alarm.v                      # Testbench verifying all 4 states (00–11)
├── constraints/
│   └── README.md                              # SLG47910V pin mapping (I/O Planner note vs. XDC)
├── fpga_project/
│   └── README.md                              # Placeholder for local .ffpga & .bin files
├── firmware/
│   └── flash_fpga.py                          # MicroPython script for RP2040 SPI flashing
├── diagrams/
│   ├── Figure_4_1_Overall_Block_Diagram.png
│   ├── Figure_4_2_Hardware_Connection_Diagram.png
│   └── Figure_6_1_Simulation_Waveform.png
└── docs/
    ├── Safety_Alarm_Presentation_Updated.pptx # Final 10-slide project presentation
    ├── CSE2596_Group1_Viva_QA.pdf             # Viva preparation guide (22 Q&As)
    └── CSE2596_Group1_Project_Handoff_Summary.pdf
```

> **Note on XDC Constraints:** This project uses **Renesas Go Configure Software Hub (ForgeFPGA Workshop)** for the `SLG47910V` FPGA rather than Xilinx Vivado. Pin constraints (`F0`, `F1`, `F17`, `F18`, `F7`) and `VDDIO = 3.300 V` are configured in the GUI **I/O Planner** and saved inside the `.ffpga` project file (see [`constraints/README.md`](constraints/README.md)).

## Implementation & Flashing Procedure

1. **RTL Design & Synthesis:** Open **Renesas Go Configure Software Hub (ForgeFPGA Workshop v6.56)**, create/open the project targeting `SLG47910V`, and add `src/main.v`.
2. **Pin Assignment:** In **I/O Planner**, set `VDDIO = 3.300 V` and map:
   - `sw1` → `F0` (`GPIO0_IN`)
   - `sw2` → `F1` (`GPIO1_IN`)
   - `red_led` → `F17` (`GPIO17_OUT`)
   - `green_led` → `F18` (`GPIO18_OUT`)
   - `buzzer` → `F7` (`GPIO7_OUT`)
3. **Generate Bitstream:** Run synthesis and export `FPGA_bitstream_MCU.bin`.
4. **Flash FPGA via RP2040:** Open **Thonny IDE**, upload `FPGA_bitstream_MCU.bin` and `firmware/flash_fpga.py` to the Shrike-Lite RP2040, and execute `shrike.flash("FPGA_bitstream_MCU.bin")`.
5. **Hardware Verification:** Test all four push-button states (`00`, `01`, `10`, `11`) against the truth table above.

## Simulation (Optional — Icarus Verilog)

```bash
iverilog -o sim.vvp src/main.v src/tb_safety_alarm.v
vvp sim.vvp
```
