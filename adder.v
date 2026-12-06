module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
    
    wire w1;
    wire w2;
    wire w3;
    wire w4;
    
    fu_add f1 (x[0],
               y[0],
              1'b0,
              w1,
              sum[0]
              );
    
    fu_add f2 (x[1],
               y[1],
              w1,
               w2,
               sum[1]
              
              );
    
    fu_add f3 (x[2],
               y[2],
              w2,
              w3,
               sum[2],
              );
    
    fu_add f4 (x[3],
               y[3],
              w3,
               sum[4],
               sum[3]
             );
    

endmodule
module fu_add( 
    input a, b, cin,
    output cout, sum );
    
    assign sum  = a^b^cin;
    assign cout = (a&b)|(b&cin)|(cin&a);

endmodule


