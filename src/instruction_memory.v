module Instr_Memory(
    input  [31:0] Addr,
    output [31:0] Instr
);

    // 256 Positions x 4 Bytes (Instr): 1024 Bytes
    // 1024 Bytes = 1 KB of Memory: 256 Instructions
    reg    [31:0] Mem [255:0];

    initial begin

		$readmemh("../mem/program.mem", Mem);

        // $readmemh("./program.mem", Mem); // Testbench in ModelSim
        
	end

    // Needs to convert PC Address value to Mem. Idx
    // Index will be equal to Addr divided by 4 (Instr = 4 Bytes)
    // Division by 4 is the same thing as Shift by 2
    assign Instr = Mem[Addr >> 2];

endmodule