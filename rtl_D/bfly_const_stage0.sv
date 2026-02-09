`timescale 1ns/1ps
module bfly_const_stage0  #(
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
reg enable_p_d4;

wire [NBITS :0]  x_loc;
wire [NBITS :0]  y_loc;
wire [NBITS :0]  x_loc_sub_mod;
wire [NBITS :0]  y_loc_add_mod;

assign x_loc         = a  + b;
assign x_loc_sub_mod = x_loc - MOD;
assign y_loc         = a  - b;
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



always @ (posedge clk or negedge rst_n) begin
  if (rst_n == 1'b0) begin
    enable_p_d1 <= 1'b0;
  end
  else begin
    enable_p_d1 <= enable_p;
  end
end
assign done_p = enable_p_d1;




endmodule
