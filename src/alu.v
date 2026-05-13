module ALU(
    input      [31:0] SrcA, SrcB,
    input      [3:0]  ALUControl,
    output            Zero,
    output reg [31:0] ALUResult
);

    always @(*) begin

        case(ALUControl)

            4'b0000: ALUResult = SrcA + SrcB; // Addition

            4'b0001: ALUResult = SrcA - SrcB; // Subtraction

            4'b0010: ALUResult = SrcA & SrcB; // AND Operation

            4'b0011: ALUResult = SrcA | SrcB; // OR Operation

            4'b0100: ALUResult = SrcA ^ SrcB; // XOR Operation

            4'b0101: ALUResult = (($signed(SrcA) < $signed(SrcB))) ? 32'b1 : 32'b0; // SLT (Set Less Than) Operation

            default: ALUResult = 32'bx;

        endcase
        
    end

    assign Zero = (ALUResult == 32'b0);

endmodule