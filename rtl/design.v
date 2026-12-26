
`timescale 1ns / 1ps

module sinegen(
    input clk,
    input [31:0] M,
    input [1:0] wave_sel,
    output dac_out,
    output square_out
    );
    
    // Phase accumulator
    reg [31:0] phase = 32'd0;
  
    always @(posedge clk) begin
        phase <= phase + M;
    end

    // Sine wave generation
    reg [11:0] sine_rom [0:1023];
    initial $readmemh("sine.mem", sine_rom);
    
    reg [11:0] sine_w = 12'd0;
    always @(posedge clk) begin
        sine_w <= sine_rom[phase[31:22]];
    end
    
    // Square wave generation
    reg [11:0] square_w = 12'd0;
    always @(posedge clk) begin
        square_w <= phase[31] ? 12'd0 : 12'd4095;
    end
    
    //Sawtooth wave generation    
    reg [11:0] sawtooth_w = 12'd0;
    always @(posedge clk) begin
        sawtooth_w <= phase[31:20];
    end
    
    // Triangle wave generation
    reg [11:0] triangle_w = 12'd0;
    always @(posedge clk) begin
        triangle_w <= phase[31] ? ~phase[30:19] : phase[30:19];
    end
    
    // Sample register
    reg [11:0] sample = 12'd0;
    always @(posedge clk) begin
        case (wave_sel)
            2'b00   : sample <= sine_w;
            2'b01   : sample <= square_w;
            2'b10   : sample <= sawtooth_w;
            2'b11   : sample <= triangle_w;
         endcase
    end
    
    // Delta-Sigma DAC
    reg [12:0] acc = 13'd0;
    
    always @(posedge clk) begin
        acc <= acc[11:0] + sample;
    end

    assign dac_out = acc[12];
    assign square_out = square_w[11];
    
endmodule
