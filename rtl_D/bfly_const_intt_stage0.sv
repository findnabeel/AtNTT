`timescale 1ns/1ps
module bfly_const_intt_stage0  #(
  parameter NBITS = 23,
  parameter MOD   = 32'd8380417,
  parameter MD    = 33'd8396807,
  parameter KVALH = 32'd22,
  parameter KVAMD = 32'd24,
  parameter D1    = 23,
  parameter D2    = 13,
  parameter D3    = 3,
  parameter D4    = 0,
  parameter NINV  = 8380417,
  parameter TW    = 32'd6635910
) (
  input                          clk,
  input                          rst_n,
  input                          enable_p,
  input                          intt_mode,
  input      [NBITS-1 :0]        a,
  input      [NBITS-1 :0]        b,
  output reg [NBITS-1 :0]        x,
  output reg [NBITS-1 :0]        y,
  output wire                    done_p
);
wire  [NBITS :0]       ahxmd_shftd;

reg  [NBITS-1 :0]        a_d1;
reg  [NBITS-1 :0]        a_d2;
reg  [NBITS-1 :0]        b_d1;
reg  [NBITS-1 :0]        b_d2;

reg enable_p_d1;
reg enable_p_d2;
reg enable_p_d3;


always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    a_d1 <= {NBITS{1'b0}};
    a_d2 <= {NBITS{1'b0}};
    //b_d1 <= {NBITS{1'b0}};
    enable_p_d1 <= 1'b0;
    enable_p_d2 <= 1'b0;
    enable_p_d3 <= 1'b0;
  end
  else begin
    a_d1 <= a;
    a_d2 <= a_d1;
    //b_d1 <= b;
    enable_p_d1 <= enable_p;
    enable_p_d2 <= enable_p_d1;
    enable_p_d3 <= enable_p_d2;
  end
end
assign done_p = intt_mode ? enable_p_d3 : enable_p_d1;


localparam [NBITS :0] MODX2 = MOD << 1;

wire [NBITS+2 :0]     a_red_sub_m;
wire [NBITS+3 :0]     a_red_sub_mx2;
wire [NBITS+1 :0]     a_red;

wire [NBITS+2 :0]     b_red_sub_m;
wire [NBITS+3 :0]     b_red_sub_mx2;
wire [NBITS+1 :0]     b_red;



//t3 = shl(t0, 10);   /* 1024*/
//t2 = sub(t3, t0);   /* 1023*/
//t4 = shl(t2, 13);   /* 8380416*/
//t1 = add(t0, t4);   /* 8380417*/

wire [NBITS-1:0] a_t0 = a;
wire [2*NBITS-1 :0] a_t1;
wire [2*NBITS-1 :0] a_t2;
wire [2*NBITS-1 :0] a_t3;
wire [2*NBITS-1 :0] a_t4;

//t3 = shl(t0, 10);   /* 1024*/
//t2 = sub(t3, t0);   /* 1023*/
//t4 = shl(t2, 13);   /* 8380416*/
//t1 = add(t0, t4);   /* 8380417*/

assign a_t3 = a_t0 << 10;   /* 1024*/
assign a_t2 = a_t3 - a_t0;   /* 1023*/
assign a_t4 = a_t2 << 13;   /* 8380416*/
assign a_t1 = a_t0 + a_t4;   /* 8380417*/

wire [2*NBITS-1:0] a_m1;
assign a_m1 = a_t1;
reg  [2*NBITS-1:0] a_m1_d1;

// 2nd multiply
//wire [NBITS:0] a_u1 = a_m1 >> KVALH;
wire [NBITS:0] a_u1 = a_m1[2*NBITS-1: KVALH];
`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//wire [2*NBITS+1:0] a_m2 = a_u1 * MD;
//t*2^23 + t*2^13 + 2^3 - 2^0
//wire [2*NBITS+1:0] m2 = (u1 << D1) + (u1 << D2) + (u1 << D3) - u1;
//wire [2*NBITS+1:0] m2 = {u1, {D1{1'b0}}} + {u1, {D2{1'b0}}} + {u1, {D3{1'b0}}} - u1;

wire [2*NBITS+1:0] a_m2;
wire [2*NBITS+1:0]
     a_m2_w1,
     a_m2_w8,
     a_m2_w7,
     a_m2_w1024,
     a_m2_w1025,
     a_m2_w8396800,
     a_m2_w8396807;

//t3 = shl(t0, 3);   /* 8*/
//t2 = sub(t3, t0);   /* 7*/
//t5 = shl(t0, 10);   /* 1024*/
//t4 = add(t0, t5);   /* 1025*/
//t6 = shl(t4, 13);   /* 8396800*/
//t1 = add(t2, t6);   /* 8396807*/

assign a_m2_w1    = a_u1;
assign a_w8       = a_m2_w1 << 3;
assign a_w7       = a_w8 - a_m2_w1;
assign a_m2_w1024 = a_m2_w1 << 10;
assign a_m2_w1025 = a_m2_w1 + a_m2_w1024;
assign a_w8396800 = a_m2_w1025 << 13;
assign a_w8396807 = a_w7 + a_w8396800;
assign a_m2       = a_w8396807;


reg  [2*NBITS+1:0] a_m2_d1;

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    a_m2_d1 <= {(2*NBITS+2){1'b0}};
    a_m1_d1 <= {(2*NBITS){1'b0}};
  end
  else begin
    a_m2_d1 <= a_m2;
    a_m1_d1 <= a_m1;
  end
end

// 3rd multiply
//wire [NBITS:0] a_u2 = a_m2_d1 >> KVAMD;
wire [NBITS:0] a_u2 = a_m2_d1[2*NBITS+1:KVAMD];
`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//t + (t << 23) - (t << 13)
//wire [2*NBITS:0] a_m3 = a_u2 * MOD;
//wire [2*NBITS:0] a_m3 = a_u2 + (a_u2 << D1) - (a_u2 << D2);
//wire [2*NBITS:0] a_m3 = a_u2 + {a_u2, {D1{1'b0}}} - {a_u2, {D2{1'b0}}};

wire [2*NBITS:0] a_m3;
wire [2*NBITS:0]
     a_m3_w1,
     a_m3_w1024,
     a_m3_w1023,
     a_m3_w8380416,
     a_m3_w8380417;

//t3 = shl(t0, 10);   /* 1024*/
//t2 = sub(t3, t0);   /* 1023*/
//t4 = shl(t2, 13);   /* 8380416*/
//t1 = add(t0, t4);   /* 8380417*/


assign a_m3_w1       = a_u2;
assign a_m3_w1024    = a_m3_w1 << 10;
assign a_m3_w1023    = a_m3_w1024 - a_m3_w1;
assign a_m3_w8380416 = a_m3_w1023 << 13;
assign a_m3_w8380417 = a_m3_w1 + a_m3_w8380416;
assign a_m3          = a_m3_w8380417;

// now final subtract
assign a_red          = a_m1_d1 - a_m3;

assign a_red_sub_m    = a_red - MOD;
assign a_red_sub_mx2  = a_red - MODX2;


reg [NBITS-1 :0]        axNinv;

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    axNinv <= {NBITS{1'b0}};
  end
  else if (enable_p_d1 == 1'b1) begin
    if (a_red_sub_m[NBITS+2] == 1'b1) begin
      axNinv <= a_red;
    end
    else if (a_red_sub_mx2[NBITS+3] == 1'b1) begin
      axNinv <= a_red_sub_m;
    end
    else begin
      axNinv <= a_red_sub_mx2;
    end
  end
end





//t3 = shl(t0, 10);   /* 1024*/
//t2 = sub(t3, t0);   /* 1023*/
//t4 = shl(t2, 13);   /* 8380416*/
//t1 = add(t0, t4);   /* 8380417*/


wire [NBITS-1:0] b_t0 = b;
wire [2*NBITS-1 :0] b_t1;
wire [2*NBITS-1 :0] b_t2;
wire [2*NBITS-1 :0] b_t3;
wire [2*NBITS-1 :0] b_t4;

//t3 = shl(t0, 10);   /* 1024*/
//t2 = sub(t3, t0);   /* 1023*/
//t4 = shl(t2, 13);   /* 8380416*/
//t1 = add(t0, t4);   /* 8380417*/

assign b_t3 = b_t0 << 10;   /* 1024*/
assign b_t2 = b_t3 - b_t0;   /* 1023*/
assign b_t4 = b_t2 << 13;   /* 8380416*/
assign b_t1 = b_t0 + b_t4;   /* 8380417*/

wire [2*NBITS-1:0] b_m1;
assign b_m1 = b_t1;
reg  [2*NBITS-1:0] b_m1_d1;

// 2nd multiply
//wire [NBITS:0] b_u1 = b_m1 >> KVALH;
wire [NBITS:0] b_u1 = b_m1[2*NBITS-1: KVALH];
`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//wire [2*NBITS+1:0] b_m2 = b_u1 * MD;
//t*2^23 + t*2^13 + 2^3 - 2^0
//wire [2*NBITS+1:0] m2 = (u1 << D1) + (u1 << D2) + (u1 << D3) - u1;
//wire [2*NBITS+1:0] m2 = {u1, {D1{1'b0}}} + {u1, {D2{1'b0}}} + {u1, {D3{1'b0}}} - u1;

wire [2*NBITS+1:0] b_m2;
wire [2*NBITS+1:0]
     b_m2_w1,
     b_m2_w8,
     b_m2_w7,
     b_m2_w1024,
     b_m2_w1025,
     b_m2_w8396800,
     b_m2_w8396807;

//t3 = shl(t0, 3);   /* 8*/
//t2 = sub(t3, t0);   /* 7*/
//t5 = shl(t0, 10);   /* 1024*/
//t4 = add(t0, t5);   /* 1025*/
//t6 = shl(t4, 13);   /* 8396800*/
//t1 = add(t2, t6);   /* 8396807*/

assign b_m2_w1    = b_u1;
assign b_w8       = b_m2_w1 << 3;
assign b_w7       = b_w8 - b_m2_w1;
assign b_m2_w1024 = b_m2_w1 << 10;
assign b_m2_w1025 = b_m2_w1 + b_m2_w1024;
assign b_w8396800 = b_m2_w1025 << 13;
assign b_w8396807 = b_w7 + b_w8396800;
assign b_m2       = b_w8396807;


reg  [2*NBITS+1:0] b_m2_d1;

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    b_m2_d1 <= {(2*NBITS+2){1'b0}};
    b_m1_d1 <= {(2*NBITS){1'b0}};
  end
  else begin
    b_m2_d1 <= b_m2;
    b_m1_d1 <= b_m1;
  end
end

// 3rd multiply
//wire [NBITS:0] b_u2 = b_m2_d1 >> KVAMD;
wire [NBITS:0] b_u2 = b_m2_d1[2*NBITS+1:KVAMD];
`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//t + (t << 23) - (t << 13)
//wire [2*NBITS:0] b_m3 = b_u2 * MOD;
//wire [2*NBITS:0] b_m3 = b_u2 + (b_u2 << D1) - (b_u2 << D2);
//wire [2*NBITS:0] b_m3 = b_u2 + {b_u2, {D1{1'b0}}} - {b_u2, {D2{1'b0}}};

wire [2*NBITS:0] a_m3;
wire [2*NBITS:0]
     b_m3_w1,
     b_m3_w1024,
     b_m3_w1023,
     b_m3_w8380416,
     b_m3_w8380417;

//t3 = shl(t0, 10);   /* 1024*/
//t2 = sub(t3, t0);   /* 1023*/
//t4 = shl(t2, 13);   /* 8380416*/
//t1 = add(t0, t4);   /* 8380417*/


assign b_m3_w1       = b_u2;
assign b_m3_w1024    = b_m3_w1 << 10;
assign b_m3_w1023    = b_m3_w1024 - b_m3_w1;
assign b_m3_w8380416 = b_m3_w1023 << 13;
assign b_m3_w8380417 = b_m3_w1 + b_m3_w8380416;
assign b_m3          = b_m3_w8380417;

// now final subtract
assign b_red          = b_m1_d1 - b_m3;

assign b_red_sub_m    = b_red - MOD;
assign b_red_sub_mx2  = b_red - MODX2;


reg [NBITS-1 :0]        bxNinv;

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    bxNinv <= {NBITS{1'b0}};
  end
  else if (enable_p_d1 == 1'b1) begin
    if (b_red_sub_m[NBITS+2] == 1'b1) begin
      bxNinv <= b_red;
    end
    else if (b_red_sub_mx2[NBITS+3] == 1'b1) begin
      bxNinv <= b_red_sub_m;
    end
    else begin
      bxNinv <= b_red_sub_mx2;
    end
  end
end



wire [NBITS :0]  x_loc;
wire [NBITS :0]  y_loc;
wire [NBITS :0]  x_loc_sub_mod;
wire [NBITS :0]  y_loc_add_mod;


assign x_loc         = intt_mode ?  (axNinv  + bxNinv) : (a + b);
assign x_loc_sub_mod = x_loc - MOD;
assign y_loc         = intt_mode ? (axNinv  - bxNinv) : (a - b);
assign y_loc_add_mod = y_loc + MOD;


always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    x <= {NBITS{1'b0}};
  end
  else if (enable_p == 1'b1) begin
    if (x_loc_sub_mod[NBITS] == 1'b1) begin
      x <= x_loc;
    end
    else begin
      x <= x_loc_sub_mod[NBITS-1 :0];
    end
  end
end

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    y <= {NBITS{1'b0}};
  end
  else if (enable_p == 1'b1) begin
    if (y_loc[NBITS] == 1'b1) begin
      y <= y_loc_add_mod[NBITS-1 :0];
    end
    else begin
      y <= y_loc;
    end
  end
end







endmodule
