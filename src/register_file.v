module Register_File(
    input         Clk, RegWrite,
    input  [4:0]  Rs1, Rs2, Rd,
    input  [31:0] WriteData,
    output [31:0] ReadData1, ReadData2
);

    reg [31:0] Reg [31:0];

    integer i;

    // Initializes all 32 Registers with zero's
    // It happens only at the start of simulation
    initial for (i = 0; i < 32; i = i + 1)
        Reg[i] = 32'b0;


    // If Rs1 or Rs2 is the first register (x0)
    // Return 32'b0 right away, if not get value

    assign ReadData1 = (Rs1 == 5'b0) ? 32'b0 : Reg[Rs1];
    
    assign ReadData2 = (Rs2 == 5'b0) ? 32'b0 : Reg[Rs2];

    always @(negedge Clk) begin
        
        if (RegWrite && Rd != 5'b0) Reg[Rd] <= WriteData;

    end

endmodule