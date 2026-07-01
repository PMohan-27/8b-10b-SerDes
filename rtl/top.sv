`timescale 1ns/1ps
import uvm_pkg::*;
`include "uvm_macros.svh"

module tb_top;

    ser_if sif();

    ser dut (
        .clk  (sif.clk),
        .rst_n(sif.rst_n)
    );

    initial sif.clk = 0;
    always #5 sif.clk = ~sif.clk;

    initial begin
        uvm_config_db #(virtual ser_if)::set(null, "uvm_test_top.*", "vif", sif);
        run_test("sig_model_test");
    end

    initial begin
        sif.rst_n = 0;
        repeat(3) @(posedge sif.clk);
        sif.rst_n = 1;
    end


endmodule