module ram_1bit (
      input wire clk,    // system clock
      input wire cs,     // chip select (active high)
      input wire we,     // wirte enable (1=write, 0=read)
      input wire din,    // 1-bit data input
      output wire dout   // 1-bit data output
    );

     //internal 1-bit storage element (sequential part)
    reg mem_bit;

     // sequential write logic; triggers only on rising edge
     always @(posedge clk) begin
           if (cs && we) begin
              mem_bit <= din; //non-blocking assignment for sequential state
           end
end

 // combinational read logic with tri-state output control
 assign dout = (cs && !we) ? mem_bit : 1'bz;

endmodule

