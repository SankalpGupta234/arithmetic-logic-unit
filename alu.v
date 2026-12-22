`include "addsub4.v"
`include "mux_4bit.v"

module alu (
    input [3:0] a, b,
    input [2:0] opcode,
    output [3:0] res
);

    wire [3:0] ADD_SUB, AND, OR, XOR, NOT, LSHIFT;

    addsub4 add_sub(.a(a), .b(b), .m(opcode[0]), .sum(ADD_SUB), .cout(), .overflow());
    assign AND = a & b;
    assign OR = a | b;
    assign XOR = a ^ b;
    assign NOT = ~a;
    assign LSHIFT = a << 1;

    mux8to1 mux(
        .a(ADD_SUB), .b(ADD_SUB), .c(AND), .d(OR), .e(XOR), .f(NOT), .g(LSHIFT), .h(4'b0000),
        .select(opcode),
        .res(res)
    );

endmodule