`timescale 1ns/1ps

module tb_systolic_2x2;
    reg clk;
    reg reset;
    reg enable;
    reg [7:0] a_in_1;
    reg [7:0] b_in_1;
    reg [7:0] a_in_2;
    reg [7:0] b_in_2;
    wire [31:0] acc_out_11;
    wire [31:0] acc_out_12;
    wire [31:0] acc_out_21;
    wire [31:0] acc_out_22;

    systolic_2x2 dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in_1(a_in_1),
        .b_in_1(b_in_1),
        .a_in_2(a_in_2),
        .b_in_2(b_in_2),
        .acc_out_11(acc_out_11),
        .acc_out_12(acc_out_12),
        .acc_out_21(acc_out_21),
        .acc_out_22(acc_out_22)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        


endmodule