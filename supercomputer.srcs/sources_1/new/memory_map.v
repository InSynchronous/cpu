module memory_map(
    input clk,
    input [7:0] addr,          // 1 byte address = 256 bytes max
    input [7:0] write_data, 
    input write_enable,  
    output [7:0] read_data
);

    reg [7:0] mem [0:255]; 

    assign read_data = mem[addr];

    always @(posedge clk) begin
        if (write_enable) begin
            mem[addr] <= write_data;
        end
    end
endmodule
