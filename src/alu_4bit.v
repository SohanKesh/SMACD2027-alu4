module alu_4bit (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [2:0] opcode,
    output reg  [3:0] result,
    output reg        zero,
    output reg        carry,
    output reg        overflow,
    output reg        negative
);

    // Combinational next-state signals
    reg [3:0] res_next;
    reg       carry_next;
    reg       ovf_next;

    always @(*) begin
        res_next   = 4'b0000;
        carry_next = 1'b0;
        ovf_next   = 1'b0;

        case (opcode)
            3'b000: begin // ADD
                {carry_next, res_next} = {1'b0, A} + {1'b0, B};
                ovf_next = (~A[3] & ~B[3] & res_next[3]) | (A[3] & B[3] & ~res_next[3]);
            end
            3'b001: begin // SUB (A - B)
                {carry_next, res_next} = {1'b0, A} - {1'b0, B};
                ovf_next = (A[3] & ~B[3] & ~res_next[3]) | (~A[3] & B[3] & res_next[3]);
            end
            3'b010: res_next = A & B;        // AND
            3'b011: res_next = A | B;        // OR
            3'b100: res_next = A ^ B;        // XOR
            3'b101: res_next = ~A;           // NOT A
            3'b110: {carry_next, res_next} = {A, 1'b0}; // SHL
            3'b111: {res_next, carry_next} = {1'b0, A}; // SHR
            default: res_next = 4'b0000;
        endcase
    end

    // Register outputs on clock edge for clean timing paths
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result   <= 4'b0000;
            zero     <= 1'b0;
            carry    <= 1'b0;
            overflow <= 1'b0;
            negative <= 1'b0;
        end else begin
            result   <= res_next;
            zero     <= (res_next == 4'b0000);
            carry    <= carry_next;
            overflow <= ovf_next;
            negative <= res_next[3];
        end
    end

endmodule