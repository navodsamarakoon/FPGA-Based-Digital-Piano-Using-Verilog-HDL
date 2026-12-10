`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 02:50:27 PM
// Design Name: 
// Module Name: digital_piano_top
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


module digital_piano_top(
    input wire clk,
    input wire reset,

    // 8 External Piano Buttons
    input wire [7:0] buttons,

    // Audio outputs
    output wire audio_out,
    output wire audio_sd
);

    wire [7:0] keys;

    // External buttons use pull-up, so pressed = 0
    assign keys = ~buttons;

    // Enable audio amplifier
    assign audio_sd = 1'b1;

    // Tone generator
    tone_generator piano_tone (
        .clk(clk),
        .reset(reset),
        .keys(keys),
        .audio_out(audio_out)
    );

endmodule







