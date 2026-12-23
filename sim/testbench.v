`timescale 1ns / 1ps

module sinegen_tb;

    reg clk = 0;
    reg [31:0] M;
    wire dac_out;

    sinegen uut (.clk(clk), .M(M), .dac_out(dac_out));

    // 100 MHz clock: toggle every 5 ns
    always #5 clk = ~clk;

    // RC filter model: y = capacitor voltage (0 to 1), RC = 10 us
    real y = 0.0;
    real v_out;
    reg [15:0] v_out_mv = 0;
    always @(posedge clk) begin
        y     = y + (dac_out - y) * 0.001;
        v_out = y * 3.3;
        v_out_mv = $rtoi(v_out * 1000);          
    end

    initial begin
        M = 32'd42950;                 // 1 kHz
        #4_000_000;                    // run 3 ms                   // run 1 ms more
        $finish;
    end

endmodule