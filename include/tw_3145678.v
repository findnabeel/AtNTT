wire [2*NBITS-1 :0] t4 = t0 << 2;
wire [2*NBITS-1 :0] t3 = t4 - t0;
wire [2*NBITS-1 :0] t6 = t3 << 3;
wire [2*NBITS-1 :0] t5 = t0 + t6;
wire [2*NBITS-1 :0] t7 = t3 << 19;
wire [2*NBITS-1 :0] t2 = t7 - t5;
wire [2*NBITS-1 :0] t1 = t2 << 1;
