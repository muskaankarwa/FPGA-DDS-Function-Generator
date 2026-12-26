`timescale 1ns / 1ps

module sinegen_tb;

    reg clk = 0;
    reg [1:0] wave_sel;
    reg [31:0] M;
    wire dac_out;
    wire square_out;

    sinegen uut (.clk(clk), .M(M), .dac_out(dac_out), .wave_sel(wave_sel), .square_out(square_out));
    // 100 MHz clock: toggle every 5 ns
    always #5 clk = ~clk;

    real y = 0.0;
    real v_out;
    reg [15:0] v_out_mv = 0;
    always @(posedge clk) begin
        y     = y + (dac_out - y) * 0.001;
        v_out = y * 3.3;
        v_out_mv = $rtoi(v_out * 1000);          
    end

    initial begin
        M = 32'd42950;                
        wave_sel = 0; //sine wave
        #2_000_000;
    
        wave_sel = 1; //square wave
        #2_000_000;    
        
        wave_sel = 2; // sawtooth wave
        #2_000_000;    
        
        wave_sel = 3; //triangle wave
        #2_000_000; 
                   
        $finish;
    end

endmodule