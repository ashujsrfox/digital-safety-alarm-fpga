# MicroPython script for Thonny IDE on the Vicharak Shrike-Lite (RP2040)
# Upload FPGA_bitstream_MCU.bin to the RP2040 alongside this script, then run.

import shrike

shrike.flash("FPGA_bitstream_MCU.bin")
