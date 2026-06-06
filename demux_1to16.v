`include "demux_1to2.v"
`include "demux_1to8.v"

module demux_1to16(
    input        i,
    input  [3:0] sel,
    output [15:0] y
);

wire w0, w1;

// First stage: 1-to-2 DEMUX
demux_1to2 d1 (
    .i(i),
    .sel(sel[3]),
    .y0(w0),
    .y1(w1)
);

// Second stage: two 1-to-8 DEMUXes
demux_1to8 d2 (
    .i(w0),
    .sel(sel[2:0]),
    .y(y[7:0])
);

demux_1to8 d3 (
    .i(w1),
    .sel(sel[2:0]),
    .y(y[15:8])
);

endmodule
