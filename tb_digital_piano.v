`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:00:16 PM
// Design Name: 
// Module Name: tb_digital_piano
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



`timescale 1ns / 1ps

module tb_digital_piano;

    reg clk;
    reg reset;
    reg [7:0] keys;
    wire audio_out;

    // Instantiate the top module
    digital_piano_top uut (
        .clk(clk),
        .reset(reset),
        .keys(keys),
        .audio_out(audio_out)
    );

    // 100 MHz clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test different piano keys
    initial begin
        reset = 1;
        keys = 8'b00000000;

        #100;
        reset = 0;

        // C4
        keys = 8'b00000001;
        #20000000;

        // D4
        keys = 8'b00000010;
        #20000000;

        // E4
        keys = 8'b00000100;
        #20000000;

        // F4
        keys = 8'b00001000;
        #20000000;

        // G4
        keys = 8'b00010000;
        #20000000;

        // A4
        keys = 8'b00100000;
        #20000000;

        // B4
        keys = 8'b01000000;
        #20000000;

        // C5
        keys = 8'b10000000;
        #20000000;

        // Stop
        keys = 8'b00000000;
        #1000;

        $finish;
    end

endmodule

