module Decoder(
    input  [31:0] Instr,
    output [6:0]  Funct7,
    output [4:0]  Rs2, Rs1,
    output [2:0]  Funct3,
    output [4:0]  Rd,
    output [6:0]  Opcode
);

    // Following riscv-rv32i-instructions.pdf
    // https://www.cs.unh.edu/~pjh/courses/cs520/15spr/riscv-rv32i-instructions.pdf

    assign Funct7 = Instr[31:25];

    assign Rs2    = Instr[24:20];

    assign Rs1    = Instr[19:15];

    assign Funct3 = Instr[14:12];

    assign Rd     = Instr[11:7];
    
    assign Opcode = Instr[6:0];

endmodule