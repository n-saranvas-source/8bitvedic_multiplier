`timescale 1ns / 1ps

module Wallence_tb;
    
    reg [3:0] a;
    reg [3:0] b;

   wire cout;
    wire [6:0] product;
    

   
   Wallence uut (
        .product(product),
.cout(cout),
        .a(a),
        .b(b)
    );

    
    initial begin
        
        $display("Time\tA\tB\tProduct\tCout");

        
        a = 4'b0000; b = 4'b0000; #10;
        $display("%d\t%b\t%b\t%b\t%b", $time, a, b, product, cout);

        a = 4'b0001; b = 4'b0011; #10;
        $display("%d\t%b\t%b\t%b\t%b", $time, a, b, product, cout);

        a = 4'b0011; b = 4'b0011; #10;
        $display("%d\t%b\t%b\t%b\t%b", $time, a, b, product, cout);

        a = 4'b1010; b = 4'b0101; #10;
        $display("%d\t%b\t%b\t%b\t%b", $time, a, b, product, cout);

        a = 4'b1010; b = 4'b1100; #10;
        $display("%d\t%b\t%b\t%b\t%b", $time, a, b, product, cout);

        a = 4'b1111; b = 4'b1111; #10;
        $display("%d\t%b\t%b\t%b\t%b", $time, a, b, product, cout);

        

        $stop; 
    end
endmodule
