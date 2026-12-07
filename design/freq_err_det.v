//==============================================================================
// File Name    : freq_err_det.v
// Block Name   : freq_err_det
// Project      : FREQ_ERR_DET
// Project Root : /home/nova/Projects/FREQ_ERR_DET
// Language     : Verilog HDL
//==============================================================================
//
// Description  :
//
//
// Dependencies :
//   None
//
// Author       : INIYAVAN
// Created On   : 12-Aug-2026
//==============================================================================
// Revision History
//------------------------------------------------------------------------------
// Version | Date        | Author     | Description
//------------------------------------------------------------------------------
// 1.0     | 12-Aug-2026 | INIYAVAN | Initial implementation
//==============================================================================

module freq_err_det #(
    parameter CLK_FREQ = 100_000_000,
    parameter REF_FREQ = 10_000
)(
    input        clk,
    input        rst_n,
    input [15:0] signal_in,

    output reg   pwm_out,
    output reg   error_flag
);

    reg [15:0] ctrl_freq;
    reg [15:0] prev_signal;
    reg [31:0] slow_cnt;

    reg [31:0] counter;
    localparam [31:0] PERIOD_COUNT = CLK_FREQ / REF_FREQ;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            slow_cnt <= 0;
        else if (slow_cnt == 1000)
            slow_cnt <= 0;
        else
            slow_cnt <= slow_cnt + 1;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ctrl_freq   <= 0;
            prev_signal <= 0;
        end else begin

            if (signal_in != prev_signal) begin
                ctrl_freq   <= signal_in;
                prev_signal <= signal_in;
            end

            else if (slow_cnt == 1000) begin
                if (ctrl_freq < REF_FREQ)
                    ctrl_freq <= ctrl_freq + 1;
                else if (ctrl_freq > REF_FREQ)
                    ctrl_freq <= ctrl_freq - 1;
            end
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            error_flag <= 0;
        else
            error_flag <= (ctrl_freq != REF_FREQ);
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 0;
            pwm_out <= 0;
        end else begin

            if (counter < PERIOD_COUNT - 1)
                counter <= counter + 1;
            else
                counter <= 0;

            pwm_out <= (counter < (PERIOD_COUNT >> 1));
        end
    end

endmodule
