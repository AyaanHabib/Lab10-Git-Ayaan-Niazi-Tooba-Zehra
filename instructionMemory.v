module instructionMemory(
input [31:0] instAddress,
output reg [31:0] instruction
);
reg [7:0] memory [0:255];
initial begin
//li x5, 0x200 -> switches address
memory[0] = 8'h93; memory[1] = 8'h02;
memory[2] = 8'h00; memory[3] = 8'h20;
//li x6, 0x100 -> LEDs address
memory[4] = 8'h13; memory[5] = 8'h03;
memory[6] = 8'h00; memory[7] = 8'h10;
// lw x28, 0(x5) inputwaiting label here
memory[8] = 8'h03; memory[9] = 8'hAE;
memory[10] = 8'h02; memory[11] = 8'h00;
// beq x28, x0, inputwaiting
memory[12] = 8'hE3; memory[13] = 8'h0E;
memory[14] = 8'h0E; memory[15] = 8'hFE;
// sw x28, 0(x6)
memory[16] = 8'h23; memory[17] = 8'h20;
memory[18] = 8'hC3; memory[19] = 8'h01;
// addi sp, sp, -4
memory[20] = 8'h13; memory[21] = 8'h01;
memory[22] = 8'hC1; memory[23] = 8'hFF;
// sw x1, 0(sp) save return address
memory[24] = 8'h23; memory[25] = 8'h20;
memory[26] = 8'h11; memory[27] = 8'h00;
// jal x1, countingstate
memory[28] = 8'hEF; memory[29] = 8'h00;
memory[30] = 8'h00; memory[31] = 8'h01;
// lw x1, 0(sp) restore return address
memory[32] = 8'h83; memory[33] = 8'h20;
memory[34] = 8'h01; memory[35] = 8'h00;
// addi sp, sp, 4
memory[36] = 8'h13; memory[37] = 8'h01;
memory[38] = 8'h41; memory[39] = 8'h00;
// beq x0, x0, inputwaiting (loop back)
memory[40] = 8'hE3; memory[41] = 8'h00;
memory[42] = 8'h00; memory[43] = 8'hFE;
// addi x28, x28, -1 countingstate label
memory[44] = 8'h13; memory[45] = 8'h0E;
memory[46] = 8'hFE; memory[47] = 8'hFF;
// sw x28, 0(x6) update LEDs
memory[48] = 8'h23; memory[49] = 8'h20;
memory[50] = 8'hC3; memory[51] = 8'h01;
// beq x28, x0, exit
memory[52] = 8'h63; memory[53] = 8'h0C;
memory[54] = 8'h0E; memory[55] = 8'h00;
// lui x29, 610 loading delay value
memory[56] = 8'hB7; memory[57] = 8'h2E;
memory[58] = 8'h26; memory[59] = 8'h00;
// addi x29, x29, 1440
memory[60] = 8'h93; memory[61] = 8'h8E;
memory[62] = 8'h0E; memory[63] = 8'h5A;
// addi x29, x29, -1 delayloop
memory[64] = 8'h93; memory[65] = 8'h8E;
memory[66] = 8'hFE; memory[67] = 8'hFF;
// bne x29, x0, delayloop
memory[68] = 8'hE3; memory[69] = 8'h9E;
memory[70] = 8'h0E; memory[71] = 8'hFE;
// beq x0, x0, countingstate
memory[72] = 8'hE3; memory[73] = 8'h02;
memory[74] = 8'h00; memory[75] = 8'hFE;
// jalr x0, 0(x1) exit
memory[76] = 8'h67; memory[77] = 8'h80;
memory[78] = 8'h00; memory[79] = 8'h00;
end
always @(*) begin
instruction = {memory[instAddress+3], memory[instAddress+2],
memory[instAddress+1], memory[instAddress]};
end
endmodule
