module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
    );
    
    wire enA;
    wire enB;
    wire enC;
    wire enD;
    
   demuxbit enable(
   .data(store),
   .sel(addr),
   .A(enA),
   .B(enB),
   .C(enC),
   .D(enD)
   );
   
   wire [7:0] dataA;
   wire [7:0] dataB;
   wire [7:0] dataC;
   wire [7:0] dataD;
   
   demux data_mem(
   .data(data),
   .sel(addr),
   .A(dataA),
   .B(dataB),
   .C(dataC),
   .D(dataD)
   );
   
   wire [7:0] memA;
   byte_memory memoryA(
   .data(dataA),
   .Enable(enA),
   .memory(memA)
   );
   
   wire [7:0] memB;
   byte_memory memoryB(
   .data(dataB),
   .Enable(enB),
   .memory(memB)
   );
   
   wire [7:0] memC;
   byte_memory memoryC(
   .data(dataC),
   .Enable(enC),
   .memory(memC)
   );
   
   wire [7:0] memD;
   byte_memory memoryD(
   .data(dataD),
   .Enable(enD),
   .memory(memD)
   );
   
   mux output_selector(
   .A(memA),
   .B(memB),
   .C(memC),
   .D(memD),
   .sel(addr),
   .Enable(1'b1),
   .Y(memory)
   );
   
   
   
endmodule
