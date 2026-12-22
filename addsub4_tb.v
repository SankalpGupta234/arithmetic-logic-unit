`include "addsub4.v"

module addsub4_tb #(parameter N = 4);

    reg [N-1:0] a, b;
    reg m;
    wire [N-1:0] sum;
    wire cout, overflow;
    integer i;
    integer errors = 0;

    addsub4 #(.N(N)) as4 (.a(a), .b(b), .m(m), .sum(sum), .cout(cout), .overflow(overflow));

    initial begin

        $dumpfile("addsub4.vcd");
        $dumpvars(0, addsub4_tb);

        for (i = 0; i < (1 << (2 * N + 1)); i = i + 1) begin

            {a, b, m} = i;
            #10;

            if (m) begin
                if (a >= b) begin 
                    if (sum == a - b && cout == 1)
                        $display("PASS: %d - %d = %d (overflow: %d)", $signed(a), $signed(b), $signed(sum), overflow);
                    else 
                        errors = errors + 1;
                        $display("FAIL: %d - %d = %d (overflow: %d)", $signed(a), $signed(b), $signed(sum), overflow);
                end
                if (a < b) begin
                    if (sum == a - b && cout == 0)
                        $display("PASS: %d - %d = %d (overflow: %d)", $signed(a), $signed(b), $signed(sum), overflow);
                    else
                        errors = errors + 1;
                        $display("FAIL: %d - %d = %d (overflow: %d)", $signed(a), $signed(b), $signed(sum), overflow);
                end
            end
            else begin
                if ({cout, sum} == a + b)
                    $display("PASS: %d + %d = %d (overflow: %d)", $signed(a), $signed(b), $signed(sum), overflow);
                else
                    errors = errors + 1;
                    $display("FAIL: %d + %d = %d (overflow: %d)", $signed(a), $signed(b), $signed(sum), overflow);
            end
        end
        $display("done! %d cases tested with %d errors", i, errors);
        $finish;
    end

endmodule