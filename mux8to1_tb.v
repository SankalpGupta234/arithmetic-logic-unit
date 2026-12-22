`include "mux_4bit.v"

module mux8to1_tb;

    reg [3:0] a, b, c, d, e, f, g, h;
    reg [2:0] select;
    wire [3:0] res;

    mux8to1 mux(.a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .h(h), .select(select), .res(res));

    reg [63:0] i;
    wire [31:0] inputs = {a, b, c, d, e, f, g, h};

    initial begin 
        $dumpfile("mux8to1.vcd");
        $dumpvars(0, mux8to1_tb);

        for (i = 0; i < (1 << 35); i = i + 1) begin 
            {a, b, c, d, e, f, g, h, select} = i;
            #10;
            
            if (res !== inputs[31 - 4 * select -: 4])
                $display("FAIL: a = %d, b = %d, c = %d, d = %d, e = %d, f = %d, g = %d, h = %d select = %d, res = %d", a, b, c, d, e, f, g, h, select, res);
            
        end
    end

endmodule