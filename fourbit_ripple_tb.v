`include "fourbit_ripple.v"

module fourbit_ripple_tb #(parameter N = 4);

    reg [N-1:0] a, b;
    reg cin;
    wire [N-1:0] sum;
    wire cout;

    fourbit_ripple #(.N(N)) fa (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    integer i;

    initial begin

        $dumpfile("fourbit_ripple.vcd");
        $dumpvars(0, fourbit_ripple_tb);

        for (i = 0; i < (1 << (2 * N + 1)); i = i + 1) begin
            {a, b, cin} = i;
            #10;
            if ({cout, sum} == a + b + cin)
                $display("PASS: %d + %d + %d = %d carry %d", a, b, cin, sum, cout);
            else
                $display("FAIL: %d + %d + %d = %d carry %d", a, b, cin, sum, cout);
        end
    end

endmodule