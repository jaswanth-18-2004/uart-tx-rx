`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 19:34:47
// Design Name: 
// Module Name: tb_uart_all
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
module tb_uart_all;
  logic clk=0, rst_n=0, tx_start=0;
  logic [7:0] tx_data=0, rx_data;
  wire line, tx_done, tx_busy, rx_done, rx_busy;
  int got=0, err=0;

  uart_tx t(.clk, .rst_n, .tx_start, .tx_data, .tx(line), .tx_done, .tx_busy);
  uart_rx r(.clk, .rst_n, .rx(line), .rx_data, .rx_done, .rx_busy);

  always #5 clk = ~clk;
  always @(posedge clk) if (rx_done) begin got++; 
  if (rx_data !== tx_data) err++; 
  end

  initial begin
    #20 rst_n = 1;
    for (int i = 0; i < 256; i++) begin
      @(negedge clk) tx_data = i; tx_start = 1;
      @(negedge clk) tx_start = 0;
      @(posedge tx_done); repeat (2) @(negedge clk);
    end
    $display("received=%0d errors=%0d", got, err);
    $finish;
  end
endmodule