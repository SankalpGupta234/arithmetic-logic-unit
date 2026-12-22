`include "bin_adder.v"

module full_adder_tb;

    reg a, b, cin;
    wire sum, cout;

    full_adder fa(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    integer i;

    initial begin
        
        $dumpfile("bin_adder.vcd");
        $dumpvars(0, full_adder_tb);

        for(i = 0; i < 8; i = i + 1) begin

            {a, b, cin} = i;
            #10;
            if ({cout, sum} == a + b + cin)
                $display("PASS: a = %b, b = %b, cin = %b -> sum = %b, cout = %b", a, b, cin, sum, cout);
            else
                $display("FAIL: a = %b, b = %b, cin = %b -> sum = %b, cout = %b", a, b, cin, sum, cout);

        end
        $finish;
    end

endmodule