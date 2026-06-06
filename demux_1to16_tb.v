`include "demux_1to16.v"

module tb;

reg i;
reg [3:0]sel;
wire [15:0]y;

demux_1to16 dut(i, sel, y);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t i=%b sel=%b y=%b",
              $time, i, sel, y);

    repeat(10) begin
        {i,sel} = $random;
        #10;
    end

   
end

endmodule


