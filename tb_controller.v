`timescale 1ns/1ns
module tb_controller;
    reg reset, enable, input_a, input_b;
    wire out;
    reg expected;
    integer i, errors;

    controller dut (.reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .out(out));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_controller);
        errors = 0;
        // All 16 synthetic cases; only T08 (0111) expects 1
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i;
            expected = (i == 7);
            #10;
            if (out !== expected) errors = errors + 1;
            $display("T%02d reset=%b enable=%b a=%b b=%b expected=%b observed=%b %s",
                     i + 1, reset, enable, input_a, input_b, expected, out,
                     (out === expected) ? "PASS" : "FAIL");
        end
        // Missing input: input_a left unconnected (z)
        {reset, enable, input_a, input_b} = 4'b01z1;
        #10;
        if (out !== 1'bx) errors = errors + 1;
        $display("Missing input_a: expected=x observed=%b %s",
                 out, (out === 1'bx) ? "PASS" : "FAIL");
        $display("Errors: %0d", errors);
        $finish;
    end
endmodule
