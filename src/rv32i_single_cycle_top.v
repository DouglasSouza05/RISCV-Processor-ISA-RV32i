`timescale 1ns/1ps

module RV32I_Single_Cycle_Top(
    input       Clk,
    input       Rst
);

    wire        PCSrc;
    wire [31:0] PCBranch;
    wire [31:0] PC;
    wire [31:0] Instr;
    wire [6:0]  Opcode;
    wire        RegWrite;
    wire        MemWrite;
    wire        ALUSrc;
    wire        MemtoReg;
    wire        Branch;
    wire        Jump;
    wire [1:0]  ALUOpcode;
    wire [4:0]  Rs1, Rs2, Rd;
    wire [31:0] WriteData;
    wire [31:0] ReadData1;
    wire [31:0] ReadData2;
    wire [31:0] ALUResult;
    wire [31:0] MemReadData;
    wire [2:0]  Funct3;
    wire [6:0]  Funct7;
    wire [3:0]  ALUControl;
    wire [31:0] SrcB;
    wire        Zero;
    wire [31:0] Imm;

    // #######################################################################################

    assign PCBranch = PC + Imm; // Used for Branch and JAL

    // BEQ (Funct3[0] = 0): Takes Branch if Zero = 1
    // BNE (Funct3[0] = 1): Takes Branch if Zero = 0
    assign PCSrc = (Branch & (Funct3[0] ^ Zero)) | Jump;

    // Choose between Immediate or data read from Register
    assign SrcB = ALUSrc ? Imm : ReadData2;

    // JAL: Saves next Address in case it needs to return
    // LW: Reads the data from the Memory to store in Reg.
    // Default: WriteData receives the value of ALUResult
    assign WriteData = Jump ? (PC + 32'd4) :
                       MemtoReg ? MemReadData : 
                       ALUResult;

    // #######################################################################################

    Program_Counter u_PC(
        .Clk      (Clk),
        .Rst      (Rst),
        .PCSrc    (PCSrc),
        .PCBranch (PCBranch),
        .PC       (PC)
    );

    Instr_Memory u_InstrMem(
        .Addr  (PC),
        .Instr (Instr)
    );

    Control_Unit u_CtrlUnit(
        .Opcode    (Opcode),
        .RegWrite  (RegWrite),
        .MemWrite  (MemWrite),
        .ALUSrc    (ALUSrc),
        .MemtoReg  (MemtoReg),
        .Branch    (Branch),
        .Jump      (Jump),
        .ALUOpcode (ALUOpcode)
    );

    Register_File u_RegFile(
        .Clk       (Clk),
        .RegWrite  (RegWrite),
        .Rs1       (Rs1),
        .Rs2       (Rs2),
        .Rd        (Rd),
        .WriteData (WriteData),
        .ReadData1 (ReadData1),
        .ReadData2 (ReadData2)
    );

    Data_Memory u_DataMem(
        .Clk         (Clk),
        .MemWrite    (MemWrite),
        .Addr        (ALUResult), // Address calculated by the ALU (LW & SW)
        .WriteData   (ReadData2), // ReadData2 read from Rs2 in the SW Instr.
        .MemReadData (MemReadData)
    );

    ALU_Control u_ALUCtrl(
        .ALUOpcode  (ALUOpcode),
        .Funct3     (Funct3),
        .Funct7     (Funct7),
        .ALUControl (ALUControl)
    );

    ALU u_ALU(
        .SrcA      (ReadData1), // ReadData1 read from RS1 -> Base Op. Reg.
        .SrcB      (SrcB),
        .ALUControl(ALUControl),
        .Zero      (Zero),
        .ALUResult (ALUResult)
    );

    Decoder u_Decoder(
        .Instr  (Instr),
        .Funct7 (Funct7),
        .Rs2    (Rs2),
        .Rs1    (Rs1),
        .Funct3 (Funct3),
        .Rd     (Rd),
        .Opcode (Opcode)
    );

    Imm_Generator u_ImmGen(
        .Instr (Instr),
        .Imm   (Imm)
    );

endmodule