localparam MEM_WIDTH    = 4;
localparam DATA_WIDTH   = 8;
localparam MEM_DEPTH    = 16777216;
localparam MEM_DATA_WIDTH = MEM_WIDTH * DATA_WIDTH;
localparam MEM_ADDR_WIDTH = $clog2(MEM_DEPTH * MEM_WIDTH);