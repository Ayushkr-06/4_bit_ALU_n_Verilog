// Code your design here
module alu_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] opcode,
    output reg  [3:0] result,
    output wire       zero,
    output reg        carry,
    output reg        overflow
);
    // 5-bit temporary sums for carry extraction
    wire [4:0] add_res = {1'b0, a} + {1'b0, b};
    wire [4:0] sub_res = {1'b0, a} + {1'b0, ~b} + 5'd1; // Two's complement: a - b

    always @(*) begin
        // Default values to prevent latches
        result   = 4'b0000;
        carry    = 1'b0;
        overflow = 1'b0;

        case (opcode)
            3'b000: begin // ADD
                result   = add_res[3:0];
                carry    = add_res[4];
                overflow = (a[3] == b[3]) && (result[3] != a[3]);
            end

            3'b001: begin // SUB (Two's complement)
                result   = sub_res[3:0];
                carry    = sub_res[4]; // 1 = no borrow, 0 = borrow
                overflow = (a[3] != b[3]) && (result[3] != a[3]);
            end

            3'b010: result = a & b; // AND
            3'b011: result = a | b; // OR
            3'b100: result = a ^ b; // XOR

            3'b101: begin // Shift Left by 1
                carry  = a[3];
                result = a << 1;
            end

            3'b110: begin // Shift Right by 1
                carry  = a[0];
                result = a >> 1;
            end

            default: begin
                result   = 4'b0000;
                carry    = 1'b0;
                overflow = 1'b0;
            end
        endcase
    end

    // Zero flag is high whenever the 4-bit result is 0
    assign zero = (result == 4'b0000);
endmodule