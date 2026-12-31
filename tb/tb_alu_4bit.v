`timescale 1ns/1ps

module tb_alu_4bit;
    reg        clk;
    reg        rst_n;
    reg  [3:0] A;
    reg  [3:0] B;
    reg  [2:0] opcode;
    wire [3:0] result;
    wire       zero;
    wire       carry;
    wire       overflow;
    wire       negative;

    integer errors = 0;

    // Instantiate the 4-bit ALU
    alu_4bit dut (
        .clk      (clk),
        .rst_n    (rst_n),
        .A        (A),
        .B        (B),
        .opcode   (opcode),
        .result   (result),
        .zero     (zero),
        .carry    (carry),
        .overflow (overflow),
        .negative (negative)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    // Helper task to apply inputs and check outputs
    task check_op;
        input [2:0] op;
        input [3:0] in_a;
        input [3:0] in_b;
        input [3:0] exp_res;
        input       exp_z;
        input       exp_c;
        input       exp_v;
        input       exp_n;
        begin
            @(negedge clk);
            opcode = op;
            A      = in_a;
            B      = in_b;
            @(posedge clk);
            #1; // Wait for registered outputs to settle
            if (result !== exp_res || zero !== exp_z || carry !== exp_c ||
                overflow !== exp_v || negative !== exp_n) begin
                $display("FAIL | op=%b A=%b B=%b | Got res=%b Z=%b C=%b V=%b N=%b | Exp res=%b Z=%b C=%b V=%b N=%b",
                         op, in_a, in_b, result, zero, carry, overflow, negative,
                         exp_res, exp_z, exp_c, exp_v, exp_n);
                errors = errors + 1;
            end else begin
                $display("PASS | op=%b A=%b B=%b -> res=%b (Z=%b C=%b V=%b N=%b)",
                         op, in_a, in_b, result, zero, carry, overflow, negative);
            end
        end
    endtask

    initial begin
        $dumpfile("alu_4bit.vcd");
        $dumpvars(0, tb_alu_4bit);

        // Reset sequence
        rst_n = 0; A = 0; B = 0; opcode = 0;
        #12;
        rst_n = 1;

        // Test all 8 opcodes + corner cases
        check_op(3'b000, 4'd3,    4'd5,    4'b1000, 0, 0, 1, 1); // ADD: 3 + 5 = 8 (signed overflow)
        check_op(3'b000, 4'd15,   4'd1,    4'b0000, 1, 1, 0, 0); // ADD: 15 + 1 = 0 (carry + zero)
        check_op(3'b001, 4'd7,    4'd2,    4'b0101, 0, 0, 0, 0); // SUB: 7 - 2 = 5
        check_op(3'b001, 4'd5,    4'd5,    4'b0000, 1, 0, 0, 0); // SUB: 5 - 5 = 0 (zero)
        check_op(3'b010, 4'b1100, 4'b1010, 4'b1000, 0, 0, 0, 1); // AND
        check_op(3'b011, 4'b1100, 4'b1010, 4'b1110, 0, 0, 0, 1); // OR
        check_op(3'b100, 4'b1100, 4'b1010, 4'b0110, 0, 0, 0, 0); // XOR
        check_op(3'b101, 4'b1010, 4'b0000, 4'b0101, 0, 0, 0, 0); // NOT A
        check_op(3'b110, 4'b1011, 4'b0000, 4'b0110, 0, 1, 0, 0); // SHL (carry out = 1)
        check_op(3'b111, 4'b1011, 4'b0000, 4'b0101, 0, 1, 0, 0); // SHR (carry out = 1)

        #10;
        if (errors == 0)
            $display("\n=== ALL 10 TESTS PASSED! ===");
        else
            $display("\n=== FAILED WITH %0d ERRORS ===", errors);
        $finish;
    end
endmodule