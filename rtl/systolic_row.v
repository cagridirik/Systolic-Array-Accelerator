module systolic_row (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire [7:0] a_in_left,
    input wire [7:0] b_in_left,
    input wire [7:0] b_in_right,
    output wire [31:0] acc_out_left,
    output wire [31:0] acc_out_right
);

    wire [7:0] a_link;

    processing_element left_pe (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_in_left),
        .b_in(b_in_left),
        .a_out(a_link),
        .b_out(),
        .acc_out(acc_out_left)
    );

    processing_element right_pe (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a_in(a_link),
        .b_in(b_in_right),
        .a_out(),
        .b_out(),
        .acc_out(acc_out_right)
    );

endmodule
