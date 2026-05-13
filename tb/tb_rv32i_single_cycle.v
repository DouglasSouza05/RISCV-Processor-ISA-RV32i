`timescale 1ns/1ps

module tb_RV32I_Single_Cycle;

    reg Clk, Rst;

    initial Clk = 0;
    always #5 Clk = ~Clk;

    RV32I_Single_Cycle_Top u_DUT(
        .Clk (Clk),
        .Rst (Rst)
    );

    // Shortcut to access Register File internals
    wire [31:0] x1  = u_DUT.u_RegFile.Reg[1];
    wire [31:0] x2  = u_DUT.u_RegFile.Reg[2];
    wire [31:0] x3  = u_DUT.u_RegFile.Reg[3];
    wire [31:0] x4  = u_DUT.u_RegFile.Reg[4];
    wire [31:0] x5  = u_DUT.u_RegFile.Reg[5];
    wire [31:0] x6  = u_DUT.u_RegFile.Reg[6];
    wire [31:0] x7  = u_DUT.u_RegFile.Reg[7];
    wire [31:0] x8  = u_DUT.u_RegFile.Reg[8];
    wire [31:0] x9  = u_DUT.u_RegFile.Reg[9];
    wire [31:0] x10 = u_DUT.u_RegFile.Reg[10];
    wire [31:0] x11 = u_DUT.u_RegFile.Reg[11];
    wire [31:0] x12 = u_DUT.u_RegFile.Reg[12];
    wire [31:0] x13 = u_DUT.u_RegFile.Reg[13];

    initial begin

        $dumpfile("rv32i_wave.vcd");
        $dumpvars(0, tb_RV32I_Single_Cycle);

        Rst = 1;
        repeat(2) @(posedge Clk);
        Rst = 0;

        // Run 20 cycles — Enough for 16 Instr.
        // Using a safety margin, may be changed
        repeat(20) @(posedge Clk);
        #1;

        // #######################################################################################

        // Student Table: Douglas Brandão de Souza — N = 14, A = 18, B = 16, C = 56, MEM_ADDR = 56

        // #######################################################################################

        $display("RESULTS: N = 14 | A = 18 | B = 16 | C = 56 | MEM_ADDR = 56");
        $display("x1  = %0d  | expected 18   | %s", x1,  x1  == 18   ? "PASS" : "FAIL"); // 0x00: ADDI x1, x0, A    -> x1 = A
        $display("x2  = %0d  | expected 16   | %s", x2,  x2  == 16   ? "PASS" : "FAIL"); // 0x04: ADDI x2, x0, B    -> x2 = B
        $display("x3  = %0d  | expected 34   | %s", x3,  x3  == 34   ? "PASS" : "FAIL"); // 0x08: ADD  x3, x1, x2   -> x3 = A + B
        $display("x4  = %0d  | expected 2    | %s", x4,  x4  == 2    ? "PASS" : "FAIL"); // 0x0C: SUB  x4, x1, x2   -> x4 = A - B
        $display("x5  = %0d  | expected 16   | %s", x5,  x5  == 16   ? "PASS" : "FAIL"); // 0x10: AND  x5, x1, x2   -> x5 = A AND B
        $display("x6  = %0d  | expected 18   | %s", x6,  x6  == 18   ? "PASS" : "FAIL"); // 0x14: OR   x6, x1, x2   -> x6 = A OR B
        $display("x7  = %0d  | expected 2    | %s", x7,  x7  == 2    ? "PASS" : "FAIL"); // 0x18: XOR  x7, x1, x2   -> x7 = A XOR B
        $display("x8  = %0d  | expected 1    | %s", x8,  x8  == 1    ? "PASS" : "FAIL"); // 0x1C: SLT  x8, x2, x1   -> x8 = 1 if B < A

                                                                                         // 0x20: SW   x3, 56(x0)   -> 34 Saved

        $display("x9  = %0d  | expected 34   | %s", x9,  x9  == 34   ? "PASS" : "FAIL"); // 0x24: LW   x9, 56(x0)   -> x9 = 34

                                                                                         // 0x28: BEQ x9, x3, Label -> Tests Branch If Equal
                                                                                         // 0x2C: ADDI x10, x0, 0   -> x10 = 0 (Branch Not Taken)

        $display("x10 = %0d  | expected 1    | %s", x10, x10 == 1    ? "PASS" : "FAIL"); // 0x30: ADDI x10, x0, 1   -> x10 = 1 (Branch Taken)
        $display("x11 = 0x%h | expected 0x38 | %s", x11, x11 == 'h38 ? "PASS" : "FAIL"); // 0x34: JAL  x11, the End -> x11 = 0x38

                                                                                         // 0x38: ADDI x12, x0, 99  -> x12 = 99 (Should Skip)

        $display("x12 = %0d  | expected 0    | %s", x12, x12 == 0    ? "PASS" : "FAIL"); // 0x38: ADDI x12, x0, 99  -> x12 = 0 (Skipped)
        $display("x13 = %0d  | expected 56   | %s", x13, x13 == 56   ? "PASS" : "FAIL"); // 0x3C: ADDI x13, x0, C   -> x13 = 56

        $finish;

    end

endmodule