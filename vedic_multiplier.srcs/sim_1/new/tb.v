`timescale 1ns / 1ps

module testbench_eightbitvedic;
    reg [7:0] a, b;
    wire [15:0] s;

    
    eightbitvedic uut (
        .a(a),
        .b(b),
        .s(s)
    );

    initial begin
    
        a = 8'b00000001;  
        b = 8'b00000001;  
        #10;  
        $display("Test Case 1: a=%d, b=%d, s=%d", a, b, s); 

        
        a = 8'b00000010;  
        b = 8'b00000011;  
        #10;
        $display("Test Case 2: a=%d, b=%d, s=%d", a, b, s);  

        a = 8'b00010010;  
        b = 8'b00001101;  
        #10;
        $display("Test Case 3: a=%d, b=%d, s=%d", a, b, s);  

        
        a = 8'b11110000;  
        b = 8'b00001111;  
        #10;
        $display("Test Case 4: a=%d, b=%d, s=%d", a, b, s);  

        a = 8'b11111111;  
        b = 8'b11111111;  
        #10;
        $display("Test Case 5: a=%d, b=%d, s=%d", a, b, s); 

        
       
        $stop;
    end
endmodule
