module rom_readmemh (
    input  wire       clk,
    input  wire [3:0] addr,     // Fixed 4-bit address input (0 to 15)
    output reg  [7:0] data_out  // Fixed 8-bit data output
);

    // Hardcoded 16-location by 8-bit memory array
    reg [7:0] mem [0:15];

    // Read initialization data from text file
  // $readmemh is a built-in Verilog system task used to read hexadecimal data from an external text file and automatically load it into an internal memory array at simulation startup ($t = 0$) or during FPGA bitstream synthesis.
  // definition : $readmemh("file_name", memory_array, [start_address], [finish_address]);  
  initial begin
        $readmemh("rom_init.hex", mem);
    end

    // Synchronous Read Operation
    always @(posedge clk) begin
        data_out <= mem[addr];
    end

endmodule
