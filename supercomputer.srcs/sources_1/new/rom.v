module rom(
    input [7:0] addr,          // byte address
    output reg [15:0] read_data
);

    reg [15:0] mem [0:127]; // 16-bit instructions, 128 instructions max
    integer i;

    initial begin
        for (i = 0; i < 128; i = i + 1)
            mem[i] = 16'h0000;

        // MOV R0, 1
        mem[0] = 16'h3001;

        // STR R0, 0xFF
        mem[1] = 16'h50FF;

        // JMP 0x02
        mem[2] = 16'h6001;
    end

    always @(*) begin
        read_data = mem[addr];
    end
endmodule
