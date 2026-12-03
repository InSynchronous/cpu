module alu(
    input clk,
    input [3:0] opcode,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] alu_output,
    output reg ne_flag
);
    always @(posedge clk) begin
        alu_output <= 8'b0;
        ne_flag <= 1'b0;
        case(opcode)
            4'b0001: alu_output = a+b;
            4'b0010: alu_output = a-b;
            4'b1011: alu_output = a & b;
            4'b1100: alu_output = a | b;
            4'b1101: alu_output = a ^ b;
            4'b1110: ne_flag = (a != b);
        endcase
    end
endmodule
