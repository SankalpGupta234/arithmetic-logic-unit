module half_adder(input a, input b, output sum, output cout);

    assign sum = a ^ b;
    assign cout = a & b;

endmodule

module full_adder(input a, input b, input cin, output sum, output cout);

    wire half_sum, cout1, cout2;

    half_adder ha0(.a(a), .b(b), .sum(half_sum), .cout(cout1));
    half_adder ha1(.a(cin), .b(half_sum), .sum(sum), .cout(cout2));

    assign cout = cout1 ^ cout2;

endmodule