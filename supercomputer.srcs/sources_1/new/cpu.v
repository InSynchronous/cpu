module cpu(
    input sysclk,
    input reset,
    output reg [1:0] led
    //output [7:0] pc_out,       // expose PC for simulation/waveform
    //output [3:0] opcode_out    // expose current opcode for simulation
);

    // Program Counter
    reg [7:0] pc;
    reg [7:0] pc_next;
    //assign pc_out = pc;

    always @(posedge sysclk or posedge reset) begin
        if (reset)
            pc <= 8'b0;
        else
            pc <= pc_next;
    end

    // Instruction decoding
    wire [15:0] instruction;
    wire [3:0] opcode;
    wire [3:0] reg_sel;
    wire [7:0] imm;

    assign opcode   = instruction[15:12];
    assign reg_sel  = instruction[11:8];
    assign imm      = instruction[7:0];
    //assign opcode_out = opcode;

    // ROM (Instruction Memory)
    rom ROM (
        .addr(pc),
        .read_data(instruction)
    );

    // Registers
    reg register_write_enable;
    reg [7:0] write_data;
    wire [7:0] reg_out;

    registers Registers (
        .clk(sysclk),
        .rst(reset),
        .data(write_data),
        .readReg(reg_sel),
        .writeReg(reg_sel),
        .writeEN(register_write_enable),
        .reg_out(reg_out)
    );

    // RAM / Memory Map
    reg RAM_Write_Enable;
    reg [7:0] RAM_Address;
    wire [7:0] memory_out;

    memory_map RAM (
        .clk(sysclk),
        .addr(RAM_Address),
        .write_data(write_data),
        .write_enable(RAM_Write_Enable),
        .read_data(memory_out)
    );

    // ALU
    (* KEEP = "TRUE" *) wire [7:0] alu_output;
    (* KEEP = "TRUE" *) wire ne_flag;

    alu ALU (
        .clk(sysclk),
        .opcode(opcode),
        .a(reg_out),
        .b(imm),
        .alu_output(alu_output),
        .ne_flag(ne_flag)
    );

    // Stack Pointer
    reg [7:0] SP;

    // Main CPU Loop
    always @(posedge sysclk or posedge reset) begin
        if (reset) begin
            pc_next <= 8'd0;
            register_write_enable <= 0;
            RAM_Write_Enable <= 0;
            write_data <= 8'd0;
            RAM_Address <= 8'd0;
            SP <= 8'd0;
            led <= 2'b00;
        end else begin
            // Defaults every cycle
            pc_next <= pc + 8'd1;
            register_write_enable <= 0;
            RAM_Write_Enable <= 0;
            //led <= 2'b00;

            case (opcode)
                4'b0000: begin // NOP
                    // do nothing
                end

                4'b0001, 4'b0010, 4'b1011, 4'b1100, 4'b1101: begin // ADD, SUB, AND, OR, XOR
                    write_data <= alu_output;
                    register_write_enable <= 1;
                end

                4'b0011: begin // MOV
                    write_data <= imm;
                    register_write_enable <= 1;
                end

                4'b0100: begin // LDR
                    write_data <= memory_out;
                    register_write_enable <= 1;
                end

                4'b0101: begin // STR
                    RAM_Address <= imm;        // use instruction immediate as address
                    write_data <= reg_out;     // value to write
                    RAM_Write_Enable <= 1;
                    if (imm == 8'hFF)
                        led[0] <= 1'b1;
                end

                4'b0110: begin // JMP
                    pc_next <= imm;
                end

                4'b0111: begin // PUSH
                    RAM_Address <= SP;
                    write_data <= reg_out;
                    RAM_Write_Enable <= 1;
                    SP <= SP + 1;
                end

                4'b1000: begin // POP
                    SP <= SP - 1;
                    RAM_Address <= SP;
                    write_data <= memory_out;
                    register_write_enable <= 1;
                end

                4'b1001: begin // CALL
                    RAM_Address <= SP;
                    write_data <= pc + 8'd2;
                    RAM_Write_Enable <= 1;
                    SP <= SP + 1;
                    pc_next <= imm;
                end

                4'b1010: begin // RET
                    SP <= SP - 1;
                    RAM_Address <= SP;
                    pc_next <= memory_out;
                end

                4'b1110: begin // CMP
                    // flags only, no writeback
                end

                4'b1111: begin // JNE
                    if (ne_flag)
                        pc_next <= imm;
                end
            endcase
        end
    end

endmodule
