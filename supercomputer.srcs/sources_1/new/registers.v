module registers(
    input clk,
    input rst,
    input [7:0] data,
    input [3:0] readReg,
    input [3:0] writeReg,
    input writeEN,
    output reg [7:0] reg_out
);

    reg [7:0] regs [0:15];
    always @(*) begin
        reg_out = regs[readReg];
    end
    always @(posedge clk) begin
        if (writeEN) begin
            regs[writeReg] = data;
        end
    end
endmodule