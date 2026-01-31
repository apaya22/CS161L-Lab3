//=========================================================================
// Name & Email must be EXACTLY as in Gradescope roster!
// Name: Andy Payan
// Email: apaya014@ucr.edu
// 
// Assignment name: Lab3
// Lab section: 21
// TA: Dr. Knight
// 
// I hereby certify that I have not received assistance on this assignment,
// or used code, from ANY outside source other than the instruction team
// (apart from what was provided in the starter file).
//
//=========================================================================

// --------------------------------------
// Opcodes 
// --------------------------------------

`define OPCODE_R_TYPE       6'b000000
`define OPCODE_LOAD_WORD    6'b100011
`define OPCODE_STORE_WORD   6'b101011
`define OPCODE_BRANCH_EQ    6'b000100
`define OPCODE_ADDI         6'b001000

module control  (
    input  wire [5:0] instr_op, 
    output wire       reg_dst,   
    output wire       branch,     
    output wire       mem_read,  
    output wire       mem_to_reg,
    output wire [1:0] alu_op,        
    output wire       mem_write, 
    output wire       alu_src,    
    output wire       reg_write
    );

    reg[8:0] control_vals;

// ------------------------------
// Insert your solution below
// ------------------------------ 
always @(instr_op)
begin 
   // Put your solution here
   case (instr_op)
    `OPCODE_R_TYPE: control_vals <= {1'b1, 1'b0, 1'b0, 1'b0, 2'b10, 1'b0, 1'b0, 1'b1};
    `OPCODE_LOAD_WORD: control_vals <= {1'b0, 1'b0, 1'b1, 1'b1, 2'b00, 1'b0, 1'b1, 1'b1};
    `OPCODE_STORE_WORD: control_vals <= {1'b0, 1'b0, 1'b0, 1'b0, 2'b00, 1'b1, 1'b1, 1'b0};
    `OPCODE_BRANCH_EQ: control_vals <= {1'b0, 1'b1, 1'b0, 1'b0, 2'b01, 1'b0, 1'b0, 1'b0};
    `OPCODE_ADDI: control_vals <= {1'b0, 1'b0, 1'b0, 1'b0, 2'b00, 1'b0, 1'b1, 1'b1};
   endcase
end

assign {reg_dst, branch, mem_read, mem_to_reg, alu_op, mem_write, alu_src, reg_write} = control_vals;
endmodule