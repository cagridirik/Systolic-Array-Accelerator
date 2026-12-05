`timescale 1ns/1ps

module tb_processing_element;
    reg clk;
    reg reset;
    reg enable;
    reg [7:0] a_in;
    reg [7:0] b_in;
    wire [7:0] a_out;
    wire [7:0] b_out;
    wire [31:0] acc_out;

    processing_element dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_in),
        .b_in(b_in),
        .a_out(a_out),
        .b_out(b_out),
        .acc_out(acc_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        enable = 0;
        a_in = 0;
        b_in = 0;

        @(posedge clk);
        @(negedge clk);

        reset = 0;
        enable = 1;
        a_in = 3;
        b_in = 4;

        @(negedge clk);
        $display("Accumulator = %0d", acc_out);
        a_in = 2;
        b_in = 5;

        @(negedge clk);
        $display("Accumulator = %0d", acc_out);
        reset = 0;
        enable = 0;
        a_in = 7;
        b_in = 6;

        @(negedge clk);
        $display("Accumulator = %0d, a_out = %0d, b_out = %0d", acc_out, a_out, b_out);
        reset = 1;
        enable = 1;
        
        @(negedge clk);
        $display("Accumulator = %0d, a_out = %0d, b_out = %0d", acc_out, a_out, b_out);
        $finish;
    end

endmodule



