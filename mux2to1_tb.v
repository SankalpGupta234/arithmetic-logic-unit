`include "mux_4bit.v"

module mux2to1_tb;

    reg [3:0] a, b;
    reg select;
    wire [3:0] res;

    mux2to1 mux(.a(a), .b(b), .select(select), .res(res));

    integer i;

    initial begin 
        $dumpfile("mux2to1.vcd");
        $dumpvars(0, mux2to1_tb);

        for (i = 0; i < 512; i = i + 1) begin 
            {a, b, select} = i;
            #10;
            
            if (res == (select ? b : a))
                $display("PASS: a = %d, b= %d, select = %d, res = %d", a, b, select, res);
            else
                $display("FAIL: a = %d, b= %d, select = %d, res = %d", a, b, select, res);
            
        end
    end

endmodule