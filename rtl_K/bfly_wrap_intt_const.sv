//mod, k, k_shft_ah, k_shft_ahxmd, md: 3329 12 11 13 5039
`timescale 1ns/1ps

module bfly_wrap_intt_const #(
  parameter NBITS    = 23,
  parameter NCHIPS   = 256,
  parameter MOD   = 23'd8380417,
  parameter MD    = 24'd8396807,
  parameter KVALH = 23'd22,
  parameter KVAMD = 23'd24,
  parameter NINV  = 23'd8380417,
  //parameter NBITS    = 12,
  //parameter NCHIPS   = 256,
  //parameter MOD      = 12'd3329,
  //parameter MD       = 13'd5039,
  //parameter KVALH    = 12'd11,
  //parameter KVAMD    = 12'd13,
  `include "/data/old_server/home/projects/fhe/modules/embedfhe/butterfly/dilithium_twiddle_powers.v"
  ) (
  input  wire                clk,
  input  wire                hresetn,
  input  wire                enable_p,
  input  wire                intt_mode,
  input  wire [NBITS-1 :0]   a[NCHIPS-1:0],
  output wire [NBITS-1 :0]   y[NCHIPS-1:0],
  input  wire [2:0]          mode,
  output wire                done_p
);


genvar  gi;
genvar  gj;
genvar  gk;
integer i;


  wire [NBITS-1 :0]   a_loc[$clog2(NCHIPS)    :0][NCHIPS-1 :0];
  wire                done_loc[$clog2(NCHIPS) :0][NCHIPS/2-1 :0];

  
  assign a_loc[0] = a;
 
generate
  for (gj = 0; gj < NCHIPS/2; gj=gj+1) begin : done_loc_gen
    assign done_loc[0][gj] = enable_p;
  end
endgenerate

generate
  for (gj = 0; gj < NCHIPS/2; gj=gj+1) begin : bf_gen
    bfly_const_intt_stage0 #(
      .MOD   (MOD),
      .MD    (MD),
      .KVALH (KVALH),
      .KVAMD (KVAMD),
      .NINV  (NINV),
      .TW    (TW[(gj % (1 << 0)) * (NCHIPS >> (0+1))]),
      .NBITS (NBITS)) u_bfly_const_inst (
        .clk          (clk),            //input  wire                
        .rst_n        (hresetn),        //input  wire                
        .enable_p     (done_loc[0][gj]),       //input  wire                
        .intt_mode    (intt_mode),
        .a            (a_loc[0][2*(gj/(2**0))*(2**0) + gj%(2**0)]),        //input  wire [NBITS-1 :0]   
        .b            (a_loc[0][2*(gj/(2**0))*(2**0) + gj%(2**0) + 2**0]),//input  wire [NBITS-1 :0]   
        .x            (a_loc[0+1][2*(gj/(2**0))*(2**0) + gj%(2**0)]),         //output reg  [NBITS-1 :0]   
        .y            (a_loc[0+1][2*(gj/(2**0))*(2**0) + gj%(2**0) + 2**0]), //output reg  [NBITS-1 :0]   
        .done_p       (done_loc[0+1][gj])                                   //output reg                 
    );
  end
endgenerate



generate
  //for (gi = 0; gi < $clog2(NCHIPS)-1; gi=gi+1) begin : bf_stage_gen
  for (gi = 1; gi < $clog2(NCHIPS); gi=gi+1) begin : bf_stage_gen
    for (gj = 0; gj < NCHIPS/2; gj=gj+1) begin : bf_gen
      bfly_const_intt #(
        .MOD    (MOD),
        .MD     (MD),
        .KVALH  (KVALH),
        .KVAMD  (KVAMD),
        .TW     (TW[(gj % (1 << gi)) * (NCHIPS >> (gi+1))]),
        .TWINTT (TW[NCHIPS - ((gj % (1 << gi)) * (NCHIPS >> (gi+1)))]),
        .NBITS  (NBITS)) u_bfly_const_inst (
          .clk          (clk),            //input  wire                
          .rst_n        (hresetn),        //input  wire                
          .enable_p     (done_loc[gi][gj]),       //input  wire                
          .intt_mode    (intt_mode),
          .a            (a_loc[gi][2*(gj/(2**gi))*(2**gi) + gj%(2**gi)]),        //input  wire [NBITS-1 :0]   
          .b            (a_loc[gi][2*(gj/(2**gi))*(2**gi) + gj%(2**gi) + 2**gi]),//input  wire [NBITS-1 :0]   
          .x            (a_loc[gi+1][2*(gj/(2**gi))*(2**gi) + gj%(2**gi)]),         //output reg  [NBITS-1 :0]   
          .y            (a_loc[gi+1][2*(gj/(2**gi))*(2**gi) + gj%(2**gi) + 2**gi]), //output reg  [NBITS-1 :0]   
          .done_p       (done_loc[gi+1][gj])                                   //output reg                 
        );
      end
    end
  endgenerate

  //assign y      = a_loc[$clog2(NCHIPS)-1];
  //assign done_p = done_loc[$clog2(NCHIPS)-1][0];
  assign y      = a_loc[$clog2(NCHIPS)];
  assign done_p = done_loc[$clog2(NCHIPS)][0];

endmodule
