module systolic_2x2 (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire [7:0] a_in_1,
    input wire [7:0] b_in_1,
    input wire [7:0] a_in_2,
    input wire [7:0] b_in_2,
    output wire [31:0] acc_out_11,
    output wire [31:0] acc_out_12,
    output wire [31:0] acc_out_21,
    output wire [31:0] acc_out_22
);
    /*
                 b_in_1               b_in_2
                    |                    |
        a_in_1 -- [11] -- a_link_1 --> [12]
                    |                    |
                b_link_1            b_link_2
                    |                    |
        a_in_2 -- [21] -- a_link_2 --> [22]
    */

    wire [7:0] a_link_1;
    wire [7:0] a_link_2;
    wire [7:0] b_link_1;
    wire [7:0] b_link_2;

    processing_element up_left (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_in_1),
        .b_in(b_in_1),
        .a_out(a_link_1),
        .b_out(b_link_1),
        .acc_out(acc_out_11)
    );

    processing_element up_right (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_link_1),
        .b_in(b_in_2),
        .a_out(),
        .b_out(b_link_2),
        .acc_out(acc_out_12)
    );

    processing_element bottom_left (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_in_2),
        .b_in(b_link_1),
        .a_out(a_link_2),
        .b_out(),
        .acc_out(acc_out_21)
    );

    processing_element bottom_right (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_link_2),
        .b_in(b_link_2),
        .a_out(),
        .b_out(),
        .acc_out(acc_out_22)
    );

endmodule