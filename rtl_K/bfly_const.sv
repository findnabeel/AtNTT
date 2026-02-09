`timescale 1ns/1ps
module bfly_const  #(
  parameter NBITS = 23,
  parameter MOD   = 32'd8380417,
  parameter MD    = 33'd8396807,
  parameter KVALH = 32'd22,
  parameter KVAMD = 32'd24,
  parameter D1    = 23,
  parameter D2    = 13,
  parameter D3    = 3,
  parameter D4    = 0,
  parameter TW    = 32'd6635910
) (
  input                          clk,
  input                          rst_n,
  input                          enable_p,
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
assign done_p = enable_p_d3;


localparam [NBITS :0] MODX2 = MOD << 1;

wire [NBITS+2 :0]     b_red_sub_m;
wire [NBITS+3 :0]     b_red_sub_mx2;
wire [NBITS+1 :0]     b_red;
//assign b_red          = b_d1*TW - (((b_d1*TW >> KVALH)*MD) >> KVAMD)*MOD;
// 1st multiply
`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//wire [2*NBITS-1:0] m1 = b_d1 * TW;
//wire [2*NBITS-1:0] m1 = b * TW;
wire [NBITS-1:0] t0 = b;
wire [2*NBITS-1 :0] t1;
wire [2*NBITS-1 :0] t2;
wire [2*NBITS-1 :0] t3;
wire [2*NBITS-1 :0] t4;
wire [2*NBITS-1 :0] t5;
wire [2*NBITS-1 :0] t6;
wire [2*NBITS-1 :0] t7;
wire [2*NBITS-1 :0] t8;
wire [2*NBITS-1 :0] t9;
wire [2*NBITS-1 :0] t10;
wire [2*NBITS-1 :0] t11;
wire [2*NBITS-1 :0] t12;
wire [2*NBITS-1 :0] t13;
wire [2*NBITS-1 :0] t14;
wire [2*NBITS-1 :0] t15;
wire [2*NBITS-1 :0] t16;
wire [2*NBITS-1 :0] t17;
`include "/data/old_server/home/projects/fhe/modules/embedfhe/butterfly/include/kyber_tw_mul.v"
wire [2*NBITS-1:0] m1 = t1;
reg  [2*NBITS-1:0] m1_d1;
reg  [2*NBITS-1:0] m1_d2;

// 2nd multiply
//wire [NBITS:0] u1 = m1 >> KVALH;
wire [NBITS:0] u1 = m1[2*NBITS-1: KVALH];
reg  [NBITS:0] u1_d;

`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//wire [2*NBITS+1:0] m2 = u1 * MD;
//t*2^23 + t*2^13 + 2^3 - 2^0
//wire [2*NBITS+1:0] m2 = (u1 << D1) + (u1 << D2) + (u1 << D3) - u1;
//wire [2*NBITS+1:0] m2 = {u1, {D1{1'b0}}} + {u1, {D2{1'b0}}} + {u1, {D3{1'b0}}} - u1;

//t3 = shl(t0, 2);   /* 4*/
//t2 = add(t0, t3);   /* 5*/
//t5 = shl(t2, 4);   /* 80*/
//t4 = add(t0, t5);   /* 81*/
//t6 = shl(t2, 10);   /* 5120*/
//t1 = sub(t6, t4);   /* 5039*/

wire [2*NBITS+1:0] m2;
wire [2*NBITS+1:0]
     m2_t0,
     m2_t1,
     m2_t2,
     m2_t3,
     m2_t4,
     m2_t5,
     m2_t6;


assign m2_t0 = u1_d;
assign m2_t3 = m2_t0 << 2;
assign m2_t2 = m2_t0 + m2_t3;
assign m2_t5 = m2_t2 << 4;
assign m2_t4 = m2_t0 + m2_t5;
assign m2_t6 = m2_t2 << 10;
assign m2_t1 = m2_t6 - m2_t4;
assign m2    = m2_t1;


reg  [2*NBITS+1:0] m2_d1;

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    m2_d1 <= {(2*NBITS+2){1'b0}};
    m1_d1 <= {(2*NBITS){1'b0}};
    m1_d2 <= {(2*NBITS){1'b0}};
    u1_d  <= {(NBITS+1){1'b0}};
  end
  else begin
    m2_d1 <= m2;
    m1_d1 <= m1;
    m1_d2 <= m1_d1;
    u1_d  <= u1;
  end
end

// 3rd multiply
//wire [NBITS:0] u2 = m2_d1 >> KVAMD;
wire [NBITS:0] u2 = m2_d1[2*NBITS+1:KVAMD];
`ifdef FPGA_RTL
  (* use_dsp = "no" *)
`endif
//t + (t << 23) - (t << 13)
//wire [2*NBITS:0] m3 = u2 * MOD;
//wire [2*NBITS:0] m3 = u2 + (u2 << D1) - (u2 << D2);
//wire [2*NBITS:0] m3 = u2 + {u2, {D1{1'b0}}} - {u2, {D2{1'b0}}};

wire [2*NBITS:0] m3;
wire [2*NBITS:0]
     m3_t0,
     m3_t1,
     m3_t2,
     m3_t3,
     m3_t4,
     m3_t5,
     m3_t6;

//t3 = shl(t0, 2);   /* 4*/
//t2 = sub(t3, t0);   /* 3*/
//t5 = shl(t0, 4);   /* 16*/
//t4 = sub(t5, t2);   /* 13*/
//t6 = shl(t4, 8);   /* 3328*/
//t1 = add(t0, t6);   /* 3329*/


assign m3_t0 = u2;
assign m3_t3 = m3_t0 << 2;
assign m3_t2 = m3_t3 - m3_t0;
assign m3_t5 = m3_t0 << 4;
assign m3_t4 = m3_t5 - m3_t2;
assign m3_t6 = m3_t4 << 8;
assign m3_t1 = m3_t0 + m3_t6;
assign m3    = m3_t1;


// now final subtract
assign b_red          = m1_d2 - m3;

assign b_red_sub_m    = b_red - MOD;
assign b_red_sub_mx2  = b_red - MODX2;


reg [NBITS-1 :0]        bw;

always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    bw <= {NBITS{1'b0}};
  end
  else if (enable_p_d1 == 1'b1) begin
    if (b_red_sub_m[NBITS+2] == 1'b1) begin
      bw <= b_red;
    end
    else if (b_red_sub_mx2[NBITS+3] == 1'b1) begin
      bw <= b_red_sub_m;
    end
    else begin
      bw <= b_red_sub_mx2;
    end
  end
end


wire [NBITS :0]  x_loc;
wire [NBITS :0]  y_loc;
wire [NBITS :0]  x_loc_sub_mod;
wire [NBITS :0]  y_loc_add_mod;

assign x_loc         = a_d2  + bw;
assign x_loc_sub_mod = x_loc - MOD;
assign y_loc         = a_d2  - bw;
assign y_loc_add_mod = y_loc + MOD;


always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    x <= {NBITS{1'b0}};
  end
  else if (enable_p_d2 == 1'b1) begin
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
  else if (enable_p_d2 == 1'b1) begin
    if (y_loc[NBITS] == 1'b1) begin
      y <= y_loc_add_mod[NBITS-1 :0];
    end
    else begin
      y <= y_loc;
    end
  end
end


endmodule
