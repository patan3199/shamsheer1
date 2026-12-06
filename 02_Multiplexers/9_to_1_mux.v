module top_module( 
    input [15:0] a, b, c, d, e, f, g, h, i,
    input [3:0] sel,
    output [15:0] out );
    
    always @ (*) begin
        if (sel ==4'd0) 
            out = a;
            else if (sel == 4'd1)
                out = b;
            else if (sel == 4'd2)
                out = c;
            else if (sel == 4'd3)
                out = d;
            else if (sel == 4'd4)
                out = e;
            else if (sel == 4'd5)
                out = f;
            else if (sel == 4'd6)
                out = g;
            else if (sel == 4'd7)
                out = h;
            else if (sel == 4'd8)
                out = i;
            else 
                out = 16'b1111111111111111;

    end
    
           

endmodule

