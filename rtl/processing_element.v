module processing_element (
    input clk,
    input reset,
    input enable,
    input wire [7:0] a_in,
    input wire [7:0] b_in,
    output reg [7:0] a_out,
    output reg [7:0] b_out,
    output reg [31:0] acc_out
);
    wire [15:0] product;
    assign product = a_in * b_in;

    always @(posedge clk) begin

        if (reset) begin
            a_out <= 0;
            b_out <= 0;
            acc_out <= 0;
        end

        else if (enable) begin
            a_out <= a_in;
            b_out <= b_in;
            acc_out <= acc_out + product;
        end
    end
endmodule

