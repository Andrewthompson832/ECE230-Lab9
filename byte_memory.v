module byte_memory(
    input [7:0] data,
    input Enable,
    output reg [7:0] memory
    );
    
    always @(Enable, data) begin
        if (Enable)
            memory = data;
    end
          
        
endmodule
