`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 11:18:08
// Design Name: 
// Module Name: tb_uart_loopback
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



`timescale 1ns/1ps

module tb_uart_loopback;

reg clk;
reg rst_n;
reg tx_start;
reg [7:0] tx_data;

wire serial_line;
wire tx_done;
wire tx_busy;

wire [7:0] rx_data;
wire rx_done;
wire rx_busy;

// UART TX
uart_tx #(
    .CLKS_PER_BIT(10)
) TX (
    .clk(clk),
    .rst_n(rst_n),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx(serial_line),
    .tx_done(tx_done),
    .tx_busy(tx_busy)
);

// UART RX
uart_rx #(
    .CLKS_PER_BIT(10)
) RX (
    .clk(clk),
    .rst_n(rst_n),
    .rx(serial_line),
    .rx_data(rx_data),
    .rx_done(rx_done),
    .rx_busy(rx_busy)
);

// Clock generation
always #5 clk = ~clk;

// Test sequence
initial begin

    clk = 0;
    rst_n = 0;
    tx_start = 0;
    tx_data = 0;

    #20;
    rst_n = 1;

    #20;
    tx_data = 8'hB2;
    tx_start = 1;

    #10;
    tx_start = 0;

    wait(rx_done == 1);

    #1;

    if(rx_data == 8'hB2)
        $display("PASS: UART TX-RX SUCCESS! DATA = %h", rx_data);
    else
        $display("FAIL: DATA MISMATCH! RECEIVED = %h", rx_data);

    #20;
    $finish;

end

endmodule

