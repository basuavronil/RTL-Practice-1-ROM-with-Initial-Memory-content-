`timescale 1ns / 1ps

module rom_tb;

    reg        clk;
    reg  [3:0] addr;
    wire [7:0] data_out;

    // Instantiate Unit Under Test (UUT) directly without parameters
    rom_readmemh uut (
        .clk(clk),
        .addr(addr),
        .data_out(data_out)
    );

    // Waveform generation for GTKWave / EDA Playground
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, rom_tb);
    end

    // 100MHz clock signal (10ns period)
    always #5 clk = ~clk;

    integer i;

    initial begin
        clk  = 0;
        addr = 0;

        #10;

        $display("-------------------------------------------");
        $display(" READING DATA LOADED VIA $readmemh          ");
        $display("-------------------------------------------");

        // Loop through all 16 memory addresses
        for (i = 0; i < 16; i = i + 1) begin
            addr = i;
            @(posedge clk);
            #1; // Delay 1ns to sample stable data output
            $display("Address: %2d | Data Read: %h", addr, data_out);
        end

        $display("-------------------------------------------");
        $finish;
    end

endmodule
