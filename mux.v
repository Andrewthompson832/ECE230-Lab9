module mux(
    input [7:0] A, [7:0] B, [7:0] C,
    input [7:0] D, [1:0] sel,
    input Enable,
    output [7:0] Y
);

    wire is_zero;
    wire is_one;
    wire is_two;
    wire is_three;

    assign is_zero  = sel == 0;
    assign is_one   = sel == 1;
    assign is_two   = sel == 2;
    assign is_three = sel == 3;
    
    assign Y = (Enable ? (is_zero ? A : is_one ? B : is_two ? C : D) : 0);

endmodule
