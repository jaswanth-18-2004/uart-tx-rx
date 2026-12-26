# UART Transmitter and Receiver (Verilog)

## Overview
This project implements a UART (Universal Asynchronous Receiver Transmitter) in Verilog. UART is a serial protocol that sends data over a single line without a shared clock, so both sides must use the same bit period.

The transmitter converts an 8-bit parallel word into a frame with a start bit, 8 data bits and a stop bit. The receiver detects the start bit, samples each bit at its middle and rebuilds the byte. Both are designed as finite state machines, and the design is verified by connecting TX to RX in a loopback simulation.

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
