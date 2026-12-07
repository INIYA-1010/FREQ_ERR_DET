//==============================================================================
// File Name    : tb_freq_err_det.v
// Block Name   : tb_freq_err_det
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

`timescale 1ns/1ps

module tb_freq_err_det;

    reg clk;
    reg rst_n;
    reg [15:0] signal_in;

    wire pwm_out;
    wire error_flag;

    // Instantiate DUT
    freq_err_det #(
        .CLK_FREQ(100_000_000),
        .REF_FREQ(10_000)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .signal_in(signal_in),
        .pwm_out(pwm_out),
        .error_flag(error_flag)
    );

    // =========================
    // 100 MHz clock
    // =========================
    always #5 clk = ~clk;

    // =========================
    // Monitor signals
    // =========================
    initial begin
        $display("TIME\t signal_in\t ctrl_freq\t error_flag\t pwm_out");
        $monitor("%0t\t %0d\t\t %0d\t\t %b\t\t %b",
                 $time, signal_in, dut.ctrl_freq, error_flag, pwm_out);
    end

    // =========================
    // Stimulus
    // =========================
    initial begin
        clk = 0;
        rst_n = 0;
        signal_in = 0;

        #100;
        rst_n = 1;

        // ---------------------------------
        // Case 1: Lower than reference
        // Expect: increase → PWM OFF → then ON
        // ---------------------------------
        signal_in = 9000;
        #5_000_000;

        // ---------------------------------
        // Case 2: Exact match
        // Expect: immediate PWM ON
        // ---------------------------------
        signal_in = 10000;
        #5_000_000;

        // ---------------------------------
        // Case 3: Higher than reference
        // Expect: decrease → PWM OFF → then ON
        // ---------------------------------
        signal_in = 12000;
        #5_000_000;

        // ---------------------------------
        // Case 4: Random value
        // ---------------------------------
        signal_in = 8500;
        #5_000_000;

        $finish;
    end

    // =========================
    // Dump waveform
    // =========================
    initial begin
        $dumpfile("freq_err_det.vcd");
        $dumpvars(0, tb_freq_err_det);
    end

endmodule
