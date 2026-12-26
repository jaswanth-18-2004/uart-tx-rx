`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 11:16:50
// Design Name: 
// Module Name: uart_rx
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



module uart_rx #(
    parameter CLKS_PER_BIT = 10
)(
    input clk,
    input rst_n,
    input rx,
    output reg [7:0] rx_data,
    output reg rx_done,
    output wire rx_busy
);

localparam IDLE  = 2'b00,
           START = 2'b01,
           DATA  = 2'b10,
           STOP  = 2'b11;

reg [1:0] state;
reg [7:0] data_reg;
reg [2:0] bit_index;
reg [15:0] clk_count;

assign rx_busy = (state != IDLE);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
        data_reg <= 0;
        rx_data <= 0;
        bit_index <= 0;
        clk_count <= 0;
        rx_done <= 0;
    end
    else begin
        rx_done <= 0;

        case(state)

            IDLE: begin
                clk_count <= 0;
                bit_index <= 0;

                if(rx == 0)
                    state <= START;
            end

            START: begin
                if(clk_count == (CLKS_PER_BIT/2)-1) begin
                    clk_count <= 0;

                    if(rx == 0)
                        state <= DATA;
                    else
                        state <= IDLE;
                end
                else
                    clk_count <= clk_count + 1;
            end

            DATA: begin
                if(clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    data_reg[bit_index] <= rx;

                    if(bit_index == 7) begin
                        bit_index <= 0;
                        state <= STOP;
                    end
                    else
                        bit_index <= bit_index + 1;
                end
                else
                    clk_count <= clk_count + 1;
            end

            STOP: begin
                if(clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    rx_data <= data_reg;
                    rx_done <= 1;
                    state <= IDLE;
                end
                else
                    clk_count <= clk_count + 1;
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule

