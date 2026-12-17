# Pin Constraints (Note on XDC vs. ForgeFPGA)

This project targets the **Vicharak Shrike-Lite** board featuring the **Renesas ForgeFPGA SLG47910V** and is built in **Renesas Go Configure Software Hub (ForgeFPGA Workshop)**.

Unlike Xilinx/AMD Vivado (which uses `.xdc` constraint files), ForgeFPGA Workshop stores pin assignments and I/O voltage settings inside the GUI **I/O Planner** and saves them within the `.ffpga` project file.

## Verified Pin Mapping & Electrical Configuration

| Signal Name | Direction | Board Pin | GPIO Header | Connected Hardware |
| :--- | :--- | :--- | :--- | :--- |
| `sw1` (Door) | Input | `F0` | `GPIO0_IN` | Tactile push-button + 1 kΩ pull-down to GND |
| `sw2` (Window) | Input | `F1` | `GPIO1_IN` | Tactile push-button + 1 kΩ pull-down to GND |
| `red_led` | Output | `F17` | `GPIO17_OUT` | 5 mm Red LED + 330 Ω series resistor |
| `green_led` | Output | `F18` | `GPIO18_OUT` | 5 mm Green LED + 330 Ω series resistor |
| `buzzer` | Output | `F7` | `GPIO7_OUT` | 1 kΩ base resistor → BC547 NPN → 5 V active piezo buzzer |

- **I/O Supply (`VDDIO`):** `3.300 V` (min `3.135 V` / max `3.465 V`)
- **Core Supply (`VDDC`):** `1.100 V` (min `1.05 V` / max `1.15 V`)
- **Pin Note:** `F2` is not brought out on the main header, and `GPIO3–GPIO6` are reserved for the RP2040-to-FPGA SPI programming bus. `F7` is used for `buzzer` to avoid configuration conflicts.
