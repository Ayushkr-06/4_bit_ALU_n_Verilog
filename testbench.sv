// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_alu_4bit;
    reg  [3:0] a, b;
    reg  [2:0] opcode;
    wire [3:0] result;
    wire       zero, carry, overflow;

    alu_4bit uut (
        .a(a), .b(b), .opcode(opcode),
        .result(result), .zero(zero), .carry(carry), .overflow(overflow)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_4bit);

        // 1. ADD: normal (3 + 4 = 7)
        a = 4'd3;  b = 4'd4;  opcode = 3'b000; #10;
        // 2. ADD: Carry + Zero (15 + 1 = 0, C=1, Z=1)
        a = 4'd15; b = 4'd1;  opcode = 3'b000; #10;
        // 3. ADD: Signed Overflow (+7 + +2 = -7 -> V=1)
        a = 4'd7;  b = 4'd2;  opcode = 3'b000; #10;

        // 4. SUB: normal (9 - 4 = 5, C=1)
        a = 4'd9;  b = 4'd4;  opcode = 3'b001; #10;
        // 5. SUB: Zero (5 - 5 = 0, Z=1, C=1)
        a = 4'd5;  b = 4'd5;  opcode = 3'b001; #10;
        // 6. SUB: Signed Overflow (+7 - (-2) = +9 -> V=1)
        a = 4'd7;  b = 4'b1110; opcode = 3'b001; #10;

        // 7. Logic ops
        a = 4'b1010; b = 4'b1100;
        opcode = 3'b010; #10; // AND -> 1000
        opcode = 3'b011; #10; // OR  -> 1110
        opcode = 3'b100; #10; // XOR -> 0110

        // 8. Shifts
        a = 4'b1001; b = 4'b0000;
        opcode = 3'b101; #10; // SHL -> 0010, C=1
        opcode = 3'b110; #10; // SHR -> 0100, C=1

        $display("Simulation finished.");
        $finish;
    end
endmodule
