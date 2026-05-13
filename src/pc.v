module Program_Counter(
    input             Clk, Rst,
    input             PCSrc,    // 1 if Branch or Jump
    input      [31:0] PCBranch, // PC + Immediate
    output reg [31:0] PC
);

    wire       [31:0] PCPlus4;
    wire       [31:0] PCNext;

    assign PCPlus4 = PC + 32'd4;

    // PCBranch works the same for Branch / Jump
    // The only change between them is the Imm value
    assign PCNext  = (PCSrc) ? PCBranch : PCPlus4;

    always @(posedge Clk or posedge Rst) begin

        if (Rst)
            PC <= 32'b0;
        else
            PC <= PCNext;
        
    end

endmodule