// ===========================================================================
// alarm_engine.sv -- two-channel cold-chain alarm (matches golden_model)
//
// Channels: low_warn (entry temp <= low_thr) and high_warn (entry temp >=
// high_thr).  Each channel has hysteresis (release at thr +/- hyst),
// debounce (consecutive samples), and a sticky latch cleared by W1C.
//
//   hyst is already in Q8.8 (alarm_cfg[7:0] * 16).
//   debounce 0 is treated as 1.
// ===========================================================================
`timescale 1ns/1ps

module alarm_engine (
  input  wire               clk,
  input  wire               rst_n,
  input  wire               valid,        // 1-cycle pulse per processed sample
  input  wire               alarm_en,     // CTRL.ALARM_EN
  input  wire signed [15:0] temp,         // filtered Q8.8
  input  wire signed [15:0] low_thr,      // ALARM_LOW_WARN
  input  wire signed [15:0] high_thr,     // ALARM_HIGH_WARN
  input  wire signed [15:0] hyst,         // hysteresis Q8.8
  input  wire [7:0]         debounce_in,
  input  wire               w1c_lo,       // clear latch_lo
  input  wire               w1c_hi,       // clear latch_hi
  output reg                active_lo,
  output reg                active_hi,
  output reg                latch_lo,
  output reg                latch_hi,
  output wire               any_alarm
);
  wire [7:0] debounce = (debounce_in == 8'd0) ? 8'd1 : debounce_in;

  reg [7:0] cnt_lo, cnt_hi;

  assign any_alarm = active_lo | active_hi;

  // -- high_warn ------------------------------------------------------------
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      active_hi <= 1'b0; latch_hi <= 1'b0; cnt_hi <= 8'd0;
    end else begin
      if (w1c_hi) latch_hi <= 1'b0;
      if (valid) begin
        if (!alarm_en) begin
          active_hi <= 1'b0;
          cnt_hi    <= 8'd0;
        end else if (!active_hi) begin
          if (temp >= high_thr) begin
            if (cnt_hi + 8'd1 >= debounce) begin
              active_hi <= 1'b1; latch_hi <= 1'b1; cnt_hi <= 8'd0;
            end else begin
              cnt_hi <= cnt_hi + 8'd1;
            end
          end else begin
            cnt_hi <= 8'd0;
          end
        end else begin
          if (temp <= (high_thr - hyst)) begin
            if (cnt_hi + 8'd1 >= debounce) begin
              active_hi <= 1'b0; cnt_hi <= 8'd0;
            end else begin
              cnt_hi <= cnt_hi + 8'd1;
            end
          end else begin
            cnt_hi <= 8'd0;
          end
        end
      end
    end
  end

  // -- low_warn -------------------------------------------------------------
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      active_lo <= 1'b0; latch_lo <= 1'b0; cnt_lo <= 8'd0;
    end else begin
      if (w1c_lo) latch_lo <= 1'b0;
      if (valid) begin
        if (!alarm_en) begin
          active_lo <= 1'b0;
          cnt_lo    <= 8'd0;
        end else if (!active_lo) begin
          if (temp <= low_thr) begin
            if (cnt_lo + 8'd1 >= debounce) begin
              active_lo <= 1'b1; latch_lo <= 1'b1; cnt_lo <= 8'd0;
            end else begin
              cnt_lo <= cnt_lo + 8'd1;
            end
          end else begin
            cnt_lo <= 8'd0;
          end
        end else begin
          if (temp >= (low_thr + hyst)) begin
            if (cnt_lo + 8'd1 >= debounce) begin
              active_lo <= 1'b0; cnt_lo <= 8'd0;
            end else begin
              cnt_lo <= cnt_lo + 8'd1;
            end
          end else begin
            cnt_lo <= 8'd0;
          end
        end
      end
    end
  end
endmodule
