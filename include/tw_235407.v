wire [2*NBITS-1 :0] t3 = t0 << 3;
wire [2*NBITS-1 :0] t2 = t3 - t0;
wire [2*NBITS-1 :0] t5 = t2 << 4;
wire [2*NBITS-1 :0] t4 = t0 + t5;
wire [2*NBITS-1 :0] t7 = t0 << 1;
wire [2*NBITS-1 :0] t6 = t4 + t7;
wire [2*NBITS-1 :0] t8 = t6 << 11;
wire [2*NBITS-1 :0] t1 = t8 - t4;
