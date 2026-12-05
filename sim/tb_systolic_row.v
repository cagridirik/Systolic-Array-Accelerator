`timescale 1ns/1ps

module tb_systolic_row;
    reg clk;
    reg reset;
    reg enable;
    reg [7:0] a_in_left;
    reg [7:0] b_in_left;
    reg [7:0] b_in_right;
    wire [31:0] acc_out_left;
    wire [31:0] acc_out_right;

    systolic_row dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in_left(a_in_left),
        .b_in_left(b_in_left),
        .b_in_right(b_in_right),
        .acc_out_left(acc_out_left),
        .acc_out_right(acc_out_right)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        enable = 0;
        a_in_left = 0;
        b_in_left = 0;
        b_in_right = 0;

        @(posedge clk);
        @(negedge clk);

        reset = 0;
        enable = 1;
        a_in_left = 3;
        b_in_left = 4;
        b_in_right = 5;

        @(negedge clk);

        $display("acc_out_left = %0d, acc_out_right = %0d", acc_out_left, acc_out_right);

        a_in_left = 0;
        b_in_left = 0;
        b_in_right = 5;

        @(negedge clk);

        $display("acc_out_left = %0d, acc_out_right = %0d", acc_out_left, acc_out_right);
        $display("Scenario 2: stall and resume");
        
        reset = 1;
        enable = 0;
        a_in_left = 0;
        b_in_left = 0;
        b_in_right = 0;

        @(negedge clk);

        $display("acc_out_left = %0d, acc_out_right = %0d", acc_out_left, acc_out_right);

        reset = 0;
        enable = 1;
        a_in_left = 3;
        b_in_left = 4;
        b_in_right = 5;

        @(negedge clk);

        $display("acc_out_left = %0d, acc_out_right = %0d", acc_out_left, acc_out_right);

        reset = 0;
        enable = 0;
        a_in_left = 0;
        b_in_left = 0;
        b_in_right = 5;

        @(negedge clk);

        $display("acc_out_left = %0d, acc_out_right = %0d", acc_out_left, acc_out_right);

        reset = 0;
        enable = 1;
        a_in_left = 0;
        b_in_left = 0;
        b_in_right = 5;
        
        @(negedge clk);

        $display("acc_out_left = %0d, acc_out_right = %0d", acc_out_left, acc_out_right);

        $finish;
    end

endmodule