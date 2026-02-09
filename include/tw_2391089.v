wire [2*NBITS-1 :0] t3 = t0 << 4;
wire [2*NBITS-1 :0] t2 = t3 - t0;
wire [2*NBITS-1 :0] t5 = t0 << 15;
wire [2*NBITS-1 :0] t4 = t5 - t2;
wire [2*NBITS-1 :0] t7 = t0 << 12;
wire [2*NBITS-1 :0] t6 = t4 + t7;
wire [2*NBITS-1 :0] t8 = t6 << 6;
wire [2*NBITS-1 :0] t1 = t4 + t8;
