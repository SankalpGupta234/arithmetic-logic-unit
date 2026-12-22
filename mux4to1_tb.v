`include "mux_4bit.v"

module mux4to1_tb;

    reg [3:0] a, b, c, d;
    reg [1:0] select;
    wire [3:0] res;

    mux4to1 mux(.a(a), .b(b), .c(c), .d(d), .select(select), .res(res));

    integer i;

    initial begin 
        $dumpfile("mux4to1.vcd");
        $dumpvars(0, mux4to1_tb);

        for (i = 0; i < (1 << 18); i = i + 1) begin 
            {a, b, c, d, select} = i;
            #10;
            
            if (res == (select[0] ? (select[1] ? d : b) : (select[1] ? c : a)));
                //$display("PASS: a = %d, b = %d, c = %d, d = %d, select = %d, res = %d", a, b, c, d, select, res);
            else
                $display("FAIL: a = %d, b = %d, c = %d, d = %d, select = %d, res = %d", a, b, c, d, select, res);
            
        end
    end

endmodule