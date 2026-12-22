`include "alu.v"

module alu_tb;

    reg [3:0] a, b;
    reg [2:0] opcode;
    wire [3:0] res;

    reg [3:0] expected;

    alu alu0(.a(a), .b(b), .opcode(opcode), .res(res));

    integer i;
    integer errors = 0;

    initial begin 
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        for (i = 0; i < (1 << 11); i = i + 1) begin 
            {a, b, opcode} = i;
            #10;
            case (opcode) 
                0: expected = a + b;
                1: expected = a - b;
                2: expected = a & b;
                3: expected = a | b;
                4: expected = a ^ b;
                5: expected = ~a;
                6: expected = a << 1;
                7: expected = 0;
            endcase

            if (res !== expected) begin 
                $display("FAIL: a = %d, b = %d, opcode = %d, res = %d", a, b, opcode, res);
                errors = errors + 1;
            end
        end

        $display("done! %d cases tested with %d errors", i, errors);
        $finish;
    end

endmodule