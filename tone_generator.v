`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 02:55:09 PM
// Design Name: 
// Module Name: tone_generator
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



module tone_generator(
    input wire clk,
    input wire reset,
    input wire [7:0] keys,
    output reg audio_out
);

    // Nexys A7 onboard clock = 100 MHz
    reg [31:0] counter;
    reg [31:0] frequency_count;

    // Musical note frequencies
    always @(*) begin
        if      (keys[0]) frequency_count = 191110; // C4 - 261.63 Hz
        else if (keys[1]) frequency_count = 170648; // D4 - 293.66 Hz
        else if (keys[2]) frequency_count = 151686; // E4 - 329.63 Hz
        else if (keys[3]) frequency_count = 143172; // F4 - 349.23 Hz
        else if (keys[4]) frequency_count = 127551; // G4 - 392 Hz
        else if (keys[5]) frequency_count = 113636; // A4 - 440 Hz
        else if (keys[6]) frequency_count = 101215; // B4 - 493.88 Hz
        else if (keys[7]) frequency_count = 95420;  // C5 - 523.25 Hz
        else              frequency_count = 0;
    end

    // Generate square wave
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter   <= 0;
            audio_out <= 0;
        end
        else if (frequency_count == 0) begin
            counter   <= 0;
            audio_out <= 0;
        end
        else if (counter >= (frequency_count - 1)) begin
            counter   <= 0;
            audio_out <= ~audio_out;
        end
        else begin
            counter <= counter + 1;
        end
    end

endmodule

