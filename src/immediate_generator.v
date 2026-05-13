module Imm_Generator(
    input      [31:0] Instr,
    output reg [31:0] Imm
);

    wire       [6:0] Opcode;

    assign Opcode = Instr[6:0];

    always @(*) begin

        case(Opcode)

            // Instr[31:0] is the Imm. Signal Bit
            // Used for Two's Complement in RV32i

            // I-Type (LW)
            7'b0000011: Imm = {{20{Instr[31]}}, Instr[31:20]};

            // I-Type (ADDI, ANDI, ORI, XORI, SLTI)
            7'b0010011: Imm = {{20{Instr[31]}}, Instr[31:20]};

            // S-Type (SW)
            7'b0100011: Imm = {{20{Instr[31]}}, Instr[31:25], Instr[11:7]};

            // #######################################################################################

            // Immediate    Bits da instrução
            // Imm[12]	    = Instr[31]
            // Imm[11]      = Instr[7]
            // Imm[10:5]    = Instr[30:25]
            // Imm[4:1]     = Instr[11:8]
            
            // SB-Type (BEQ, BNE)
            7'b1100011: Imm = {{19{Instr[31]}}, Instr[31], Instr[7], Instr[30:25], Instr[11:8], 1'b0};

            // #######################################################################################

            // U-Type (LUI)
            7'b0110111: Imm = {Instr[31:12], {12{1'b0}}};

            // #######################################################################################

            // Immediate    Bits da instrução
            // Imm[20]	    = Instr[31]
            // Imm[19:12]   = Instr[19:12]
            // Imm[11]      = Instr[20]
            // Imm[10:1]    = Instr[30:21]

            // UJ-Type (JAL)
            7'b1101111: Imm = {{11{Instr[31]}}, Instr[31], Instr[19:12], Instr[20], Instr[30:21], 1'b0};

            // #######################################################################################

            default: Imm = 32'bx;

        endcase

    end

endmodule