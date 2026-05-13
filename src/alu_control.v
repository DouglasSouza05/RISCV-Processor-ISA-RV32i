module ALU_Control(
    input      [1:0] ALUOpcode,
    input      [2:0] Funct3,
    input      [6:0] Funct7,
    output reg [3:0] ALUControl
);

    always @(*) begin
        
        case(ALUOpcode)

            // ALUOpcode 2'b00 will always be Addition
            // Used by LW and SW to calculate the address
            2'b00: ALUControl = 4'b0000;

            // ALUOpcode 2'b01 will always be Subtraction
            // Used by Branch Operations like BEQ and BNE
            2'b01: ALUControl = 4'b0001;
                
            2'b10: begin

                case (Funct3)

                    // Sub (funct7 = 0100000) or Add (funct7 = 0000000)
                    3'b000: ALUControl = (Funct7 == 7'b0100000) ? 4'b0001 : 4'b0000;

                    3'b010: ALUControl =  4'b0101; // SLT Operation

                    3'b100: ALUControl =  4'b0100; // XOR Operation

                    3'b110: ALUControl =  4'b0011; // OR Operation

                    3'b111: ALUControl =  4'b0010; // AND Operation

                    default: ALUControl = 4'bxxxx;

                endcase

            end

            // ALUOpcode 2'b11 will be used by LUI Op
            // Add. Op between SrcA = x0 & SrcB = Imm
            2'b11: ALUControl = 4'b0000;

            default: ALUControl = 4'bxxxx;

        endcase

    end

endmodule