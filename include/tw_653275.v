wire [2*NBITS-1 :0] t3 = t0 << 2;
wire [2*NBITS-1 :0] t2 = t0 + t3;
wire [2*NBITS-1 :0] t5 = t0 << 5;
wire [2*NBITS-1 :0] t4 = t2 + t5;
wire [2*NBITS-1 :0] t7 = t2 << 6;
wire [2*NBITS-1 :0] t6 = t7 - t0;
wire [2*NBITS-1 :0] t8 = t6 << 11;
wire [2*NBITS-1 :0] t1 = t8 - t4;
