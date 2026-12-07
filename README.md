# Frequency Error Detector (`FREQ_ERR_DET`) — Verilog RTL

[![RTL Simulation CI](https://github.com/INIYA-1010/FREQ_ERR_DET/actions/workflows/rtl-sim.yml/badge.svg)](https://github.com/INIYA-1010/FREQ_ERR_DET/actions/workflows/rtl-sim.yml)
![Language](https://img.shields.io/badge/HDL-Verilog--2005-blue)
![Clock](https://img.shields.io/badge/CLK__FREQ-100%20MHz-informational)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A **Digital Frequency Error Detector (`freq_err_det`)** in Verilog HDL (`CLK_FREQ = 100 MHz`, `REF_FREQ = 10 kHz`, `PERIOD_COUNT = 10,000` cycles) that measures/monitors `16-bit` input signal thresholds (`signal_in[15:0]`) and drives `pwm_out` alongside an out-of-range **`error_flag`** output.

---

## Port Interface ([`design/freq_err_det.v`](design/freq_err_det.v))
| Port | Width | Direction | Description |
|---|---|---|---|
| `clk` | `1` | Input | System clock (`100 MHz` default) |
| `rst_n` | `1` | Input | Active-low reset |
| `signal_in` | `16` | Input | Input signal frequency/count value |
| `pwm_out` | `1` | Output | Generated PWM output pulse |
| `error_flag` | `1` | Output | Frequency deviation error flag |

---

## Quick Simulation (Icarus Verilog)
```bash
git clone https://github.com/INIYA-1010/FREQ_ERR_DET.git
cd FREQ_ERR_DET
iverilog -g2005 -o sim.vvp design/freq_err_det.v design/tb_freq_err_det.v
vvp sim.vvp
```
