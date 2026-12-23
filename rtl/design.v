`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.10.2026 17:16:52
// Design Name: 
// Module Name: sinegen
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


module sinegen(
    input clk,
    input [31:0] M,
    output dac_out
    );
    
    reg [31:0] phase = 32'd0;
  
    always @(posedge clk) begin
        phase <= phase + M;
    end
    reg [11:0] sine_rom [0:1023];
    initial $readmemh("sine.mem", sine_rom);
    
    reg [11:0] sine_w = 12'd0;
    always @(posedge clk) begin
        sine_w <= sine_rom[phase[31:22]];
    end
    
    reg [11:0] sample = 12'd0;
    always @(posedge clk) begin
        sample <= sine_w;
    end
    
    reg [12:0] acc = 13'd0;
    
    always @(posedge clk) begin
        acc <= acc[11:0] + sample;
    end
    assign dac_out = acc[12];
    
endmodule
