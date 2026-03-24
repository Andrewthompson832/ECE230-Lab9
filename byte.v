module byte(
    input data,
    input Enable,
    output reg Q,
    output NotQ
    );
    
    always @(Enable, data) begin
        if (Enable)
            Q = data;
    end
    
    assign NotQ = ~Q;
          
        
endmodule
