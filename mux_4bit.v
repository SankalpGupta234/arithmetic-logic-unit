module mux2to1 (input [3:0] a, input [3:0] b, input select, output [3:0] res);

    wire [3:0] select_4bit = {4{select}};

    assign res = (a & ~select_4bit) | (b & select_4bit);

endmodule

module mux4to1 (
    input [3:0] a, b, c, d,
    input [1:0] select,
    output [3:0] res
    );

    wire [3:0] select_ab, select_cd;

    mux2to1 mux0(.a(a), .b(b), .select(select[0]), .res(select_ab));
    mux2to1 mux1(.a(c), .b(d), .select(select[0]), .res(select_cd));
    mux2to1 mux2(.a(select_ab), .b(select_cd), .select(select[1]), .res(res));

endmodule

module mux8to1 (
    input [3:0] a, b, c, d, e, f, g, h,
    input [2:0] select,
    output [3:0] res
    );

    wire [3:0] select_abcd, select_efgh;

    mux4to1 mux0(.a(a), .b(b), .c(c), .d(d), .select(select[1:0]), .res(select_abcd));
    mux4to1 mux1(.a(e), .b(f), .c(g), .d(h), .select(select[1:0]), .res(select_efgh));
    mux2to1 mux2(.a(select_abcd), .b(select_efgh), .select(select[2]), .res(res));

endmodule