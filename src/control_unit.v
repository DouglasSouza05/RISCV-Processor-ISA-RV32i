module Control_Unit(
    input      [6:0] Opcode,
    output reg       RegWrite, MemWrite, ALUSrc, MemtoReg, Branch, Jump,
    output reg [1:0] ALUOpcode
);

    always @(*) begin

        case(Opcode)

            // R-Type (ADD, SUB, AND, OR, XOR, SLT)
            7'b0110011: begin
                RegWrite  = 1'b1;
                MemWrite  = 1'b0;
                ALUSrc    = 1'b0;
                MemtoReg  = 1'b0;
                Branch    = 1'b0;
                Jump      = 1'b0;
                ALUOpcode = 2'b10;
            end

            // I-Type (LW)
            7'b0000011: begin
                RegWrite  = 1'b1;
                MemWrite  = 1'b0;
                ALUSrc    = 1'b1;
                MemtoReg  = 1'b1;
                Branch    = 1'b0;
                Jump      = 1'b0;
                ALUOpcode = 2'b00;
            end

            // I-Type (ADDI, ANDI, ORI, XORI, SLTI)
            7'b0010011: begin
                RegWrite  = 1'b1;
                MemWrite  = 1'b0;
                ALUSrc    = 1'b1;
                MemtoReg  = 1'b0;
                Branch    = 1'b0;
                Jump      = 1'b0;
                ALUOpcode = 2'b10; // Still uses Funct3 and Funct7
                                   // SrcB is changed by Immediate
            end

            // S-Type (SW)
            7'b0100011: begin
                RegWrite  = 1'b0;
                MemWrite  = 1'b1;
                ALUSrc    = 1'b1;
                MemtoReg  = 1'b0;
                Branch    = 1'b0;
                Jump      = 1'b0;
                ALUOpcode = 2'b00;
            end
            
            // SB-Type (BEQ, BNE)
            7'b1100011: begin
                RegWrite  = 1'b0;
                MemWrite  = 1'b0;
                ALUSrc    = 1'b0;
                MemtoReg  = 1'b0;
                Branch    = 1'b1;
                Jump      = 1'b0;
                ALUOpcode = 2'b01;
            end

            // U-Type (LUI)
            7'b0110111: begin
                RegWrite  = 1'b1;
                MemWrite  = 1'b0;
                ALUSrc    = 1'b1;
                MemtoReg  = 1'b0;
                Branch    = 1'b0;
                Jump      = 1'b0;
                ALUOpcode = 2'b00; // Don't care
            end

            // UJ-Type (JAL)
            7'b1101111: begin
                RegWrite  = 1'b1;
                MemWrite  = 1'b0;
                ALUSrc    = 1'b0;
                MemtoReg  = 1'b0;
                Branch    = 1'b0;
                Jump      = 1'b1;
                ALUOpcode = 2'b00; // Don't care
            end

            default: begin
                RegWrite  = 1'bx;
                MemWrite  = 1'bx;
                ALUSrc    = 1'bx;
                MemtoReg  = 1'bx;
                Branch    = 1'bx;
                Jump      = 1'bx;
                ALUOpcode = 2'bxx;
            end

        endcase

    end

endmodule