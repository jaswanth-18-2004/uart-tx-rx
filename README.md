# UART Transmitter and Receiver (Verilog)

## Overview
FSM-based UART TX and RX. Frame: 1 start bit, 8 data bits (LSB first), 1 stop bit, no parity.

## Features
- Parameterized bit period (`CLKS_PER_BIT`, default 10)
- Mid-bit sampling in the receiver
- False start-bit rejection
- `busy` and `done` status signals

## State Diagram (TX and RX)
![Diagram](picture/state_diagram.png)

## Verification
- `tb_uart_all`: TX-to-RX loopback of all 256 byte values, zero errors
- `tb_uart_loopback`: single-byte loopback check

## Waveform
![Waveform](waveforms/waveform.png)

Loopback of byte 0xB2 (`tb_uart_loopback`): start bit, data bits LSB first, stop bit; `rx_data` receives `b2`.

## Project Structure
```
rtl/uart_tx.v, uart_rx.v
tb/tb_uart_all.v, tb_uart_loopback.v
picture/
waveforms/
documentation/
README.md
```

## Tools
AMD Vivado (XSim).

## Future Improvements
- Two-flip-flop synchronizer on `rx`
- Stop-bit (framing error) check
- Parity support
