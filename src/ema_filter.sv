// ===========================================================================
// ema_filter.sv -- guard-bit EMA low-pass filter (matches golden_model)
//
//   acc    : signed (16 + SHIFT)-bit accumulator holding state * 2^SHIFT
//   prime  : acc = x << SHIFT, y = x
//   update : acc = sat(acc + x - (acc >>> SHIFT)), y = acc >>> SHIFT
//
// The guard bits avoid the floor bias of a plain `state += (x-state)>>SHIFT`
// (which stalls ~7 LSB below the target when the input rises).  Shift + add
// only: no multiplier/divider.
// ===========================================================================
`timescale 1ns/1ps

module ema_filter #(
  parameter integer SHIFT = 3
)(
  input  wire               clk,
  input  wire               rst_n,
  input  wire               valid,       // 1-cycle pulse: process one sample
  input  wire               filter_en,   // CTRL.FILTER_EN
  input  wire               ema_en,      // CTRL.EMA_EN
  input  wire signed [15:0] x,           // raw Q8.8
  output reg  signed [15:0] y,           // filtered Q8.8
  output reg                primed
);
  localparam integer ACC_BITS = 16 + SHIFT;              // 19
  localparam integer ACC_MAX  = (1 << (ACC_BITS-1)) - 1; //  262143
  localparam integer ACC_MIN  = -(1 << (ACC_BITS-1));    // -262144

  reg signed [ACC_BITS-1:0] acc;

  wire signed [31:0] acc32 = {{(32-ACC_BITS){acc[ACC_BITS-1]}}, acc};
  wire signed [31:0] x32   = {{(32-16){x[15]}}, x};
  wire signed [31:0] shr32 = acc32 >>> SHIFT;
  wire signed [31:0] acc_sum = acc32 + x32 - shr32;

  wire signed [ACC_BITS-1:0] acc_sat =
      (acc_sum > ACC_MAX) ? ACC_MAX[ACC_BITS-1:0] :
      (acc_sum < ACC_MIN) ? ACC_MIN[ACC_BITS-1:0] :
                            acc_sum[ACC_BITS-1:0];

  wire signed [ACC_BITS-1:0] x_shift = x32[ACC_BITS-1:0] <<< SHIFT;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      acc    <= {ACC_BITS{1'b0}};
      y      <= 16'sd0;
      primed <= 1'b0;
    end else if (valid) begin
      if (!filter_en || !primed) begin
        acc    <= x_shift;
        y      <= x;
        primed <= 1'b1;
      end else if (ema_en) begin
        acc <= acc_sat;
        y   <= acc_sat[ACC_BITS-1:SHIFT];   // (acc >> SHIFT), low 16 bits
      end else begin
        acc <= x_shift;
        y   <= x;
      end
    end
  end
endmodule
