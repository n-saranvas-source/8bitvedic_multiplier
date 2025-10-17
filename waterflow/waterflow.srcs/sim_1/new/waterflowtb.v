`timescale 1ns / 1ps

module waterflow_tb;
    // Inputs
    reg clk;
    reg reset;
    reg [2:0] s;
    
    // Outputs
    wire fr1;
    wire fr2;
    wire fr3;
    wire dfr;
    
    // Instantiate the Unit Under Test (UUT)
    waterflow uut (
        .clk(clk), 
        .reset(reset), 
        .s(s), 
        .fr1(fr1), 
        .fr2(fr2), 
        .fr3(fr3), 
        .dfr(dfr)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 ns (100 MHz clock)
    end
    
    // Test sequence
    initial begin
        // Initialize inputs
        reset = 1;
        s = 3'b000;
        
        // Wait for the global reset to finish
        #10;
        
        // Apply reset
        reset = 1;
        #10;
        reset = 0;
        
        // Test the state transitions
        // Case 1: Start with all inputs low
        #10 s = 3'b000;
        
        // Case 2: Test input s[0]
        #10 s = 3'b001;
        
        // Case 3: Test input s[1]
        #10 s = 3'b010;
        
        // Case 4: Test input s[2]
        #10 s = 3'b100;
        
        // Case 5: Test combination s[0], s[1], s[2]
        #10 s = 3'b111;
        
        // Case 6: Reset again
        #10 reset = 1;
        #10 reset = 0;
        
        // End the test
        #50 $finish;
    end
endmodule
