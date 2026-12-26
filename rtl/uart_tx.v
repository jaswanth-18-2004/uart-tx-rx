`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2026 11:16:24
// Design Name: 
// Module Name: uart_tx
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



module uart_tx #(
    parameter CLKS_PER_BIT = 10
)(
    input clk,
    input rst_n,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output reg tx_done,
    output wire tx_busy
);

localparam IDLE  = 2'b00,
           START = 2'b01,
           DATA  = 2'b10,
           STOP  = 2'b11;

reg [1:0] state;
reg [7:0] data_reg;
reg [2:0] bit_index;
reg [15:0] clk_count;

assign tx_busy = (state != IDLE);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        state <= IDLE;
        tx <= 1'b1;
        tx_done <= 0;
        data_reg <= 0;
        bit_index <= 0;
        clk_count <= 0;
    end
    else begin
        tx_done <= 0;

        case(state)

            IDLE: begin
                tx <= 1'b1;
                clk_count <= 0;
                bit_index <= 0;

                if(tx_start) begin
                    data_reg <= tx_data;
                    state <= START;
                end
            end

            START: begin
                tx <= 1'b0;

                if(clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    state <= DATA;
                end
                else
                    clk_count <= clk_count + 1;
            end

            DATA: begin
                tx <= data_reg[bit_index];

                if(clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;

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
                tx <= 1'b1;

                if(clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    tx_done <= 1;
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

