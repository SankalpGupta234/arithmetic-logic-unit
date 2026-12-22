`include "bin_adder.v"

module fourbit_ripple #(parameter N = 4) (
    input [N-1:0] a, b,
    input cin,
    output [N-1:0] sum,
    output cn1,
    output cout
);

    wire [N:0] carry;
    assign carry[0] = cin;

    genvar i;

    generate
        for (i = 0; i < N; i = i + 1) begin
            full_adder fa_i(.a(a[i]), .b(b[i]), .cin(carry[i]), .sum(sum[i]), .cout(carry[i + 1]));
        end
    endgenerate

    assign cout = carry[N];
    assign cn1 = carry[N - 1];

endmodule