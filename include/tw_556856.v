wire [2*NBITS-1 :0] t4 = t0 << 4;
wire [2*NBITS-1 :0] t3 = t0 + t4;
wire [2*NBITS-1 :0] t6 = t0 << 3;
wire [2*NBITS-1 :0] t5 = t3 + t6;
wire [2*NBITS-1 :0] t7 = t3 << 12;
wire [2*NBITS-1 :0] t2 = t7 - t5;
wire [2*NBITS-1 :0] t1 = t2 << 3;
