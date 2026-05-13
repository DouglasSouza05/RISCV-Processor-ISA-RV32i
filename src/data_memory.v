module Data_Memory(
    input         Clk,
    input         MemWrite,
    input  [31:0] Addr, WriteData,
    output [31:0] MemReadData
);

    // 256 Positions x 4 Bytes (Data): 1024 Bytes
    // 1024 Bytes = 1 KB of Memory: 256 Data
    reg    [31:0] Mem [255:0];

    // Needs to convert Address value to Mem. Idx
    // Index will be equal to Addr divided by 4 (Data = 4 Bytes)
    // Division by 4 is the same thing as Shift by 2

    assign MemReadData = Mem[Addr >> 2];

    always @(posedge Clk) begin

        // Only if MemWrite was activated by Control Unit
        if (MemWrite) Mem[Addr >> 2] <= WriteData;
        
    end

endmodule