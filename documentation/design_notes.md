# UART Transmitter and Receiver (Verilog)

## Design Notes

Frame: start bit (0), 8 data bits LSB first, stop bit (1).

The receiver waits half a bit after the falling edge, checks the start bit again, then samples once per bit period.

Known limits: no rx synchronizer, no stop-bit check, no parity.
