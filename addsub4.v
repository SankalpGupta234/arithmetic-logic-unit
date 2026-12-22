`include "fourbit_ripple.v"

module addsub4 #(parameter N = 4) (
    input [N-1:0] a,
    input [N-1:0] b,
    input m,    // m = 0 is add, m = 1 is subtract
    output [N-1:0] sum,
    output cout,
    output overflow
    );

    wire [N-1:0] b_flip = b ^ {N{m}}; // {4{m}} is {m, m, m, m}
    wire cn1; // carry into the msb (req for overflow)

    fourbit_ripple #(.N(N)) fb (.a(a), .b(b_flip), .cin(m), .sum(sum), .cout(cout), .cn1(cn1));

    assign overflow = cn1 ^ cout;

endmodule