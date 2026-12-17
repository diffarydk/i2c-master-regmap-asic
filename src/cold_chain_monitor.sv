// ===========================================================================
// cold_chain_monitor.sv -- top level
//
// Register-mapped cold-chain I2C master monitor.  Mirrors golden_model/:
//   * I2C master reads a TMP102-style sensor (pointer 0x00, 2 bytes)
//   * guard-bit EMA low-pass filter
//   * two-channel alarm (low_warn / high_warn) with hysteresis/debounce/latch
//   * min/max, sample/error counters
//   * host register access over a byte-level UART frame protocol
//
// Pins: clk, rst_n, rx, tx, sda_i, sda_oe, scl_oe, alarm_hi, alarm_lo.
// ===========================================================================
`timescale 1ns/1ps
`include "regmap.svh"

module cold_chain_monitor #(
  parameter integer CLK_HZ = 50_000_000,
  parameter integer SCL_HZ = 100_000,
  parameter integer BAUD   = 115200
)(
  input  wire clk,
  input  wire rst_n,
  input  wire rx,
  output wire tx,
  input  wire sda_i,
  output wire sda_oe,
  output wire scl_oe,
  output wire alarm_hi,
  output wire alarm_lo
);
  // ---------------------------------------------------------------- regs
  reg [31:0] r_ctrl, r_sample_period, r_i2c_cfg, r_temp_raw, r_temp_filtered,
             r_temp_min, r_temp_max, r_alarm_low_warn, r_alarm_high_warn,
             r_alarm_cfg, r_sample_cnt, r_error_cnt, r_scratch;

  reg f_sample_valid, f_filter_init, f_nack, f_timeout, f_range;
  reg have_stats;
  reg signed [15:0] min_q, max_q;

  // ---------------------------------------------------------------- helpers
  function signed [15:0] decode_temp(input [15:0] word);
    reg signed [11:0] raw12;
    begin
      raw12 = word[15:4];
      decode_temp = $signed({{4{raw12[11]}}, raw12}) <<< 4;
    end
  endfunction

  function [31:0] encode_temp(input signed [15:0] q);
    begin
      encode_temp = {{16{q[15]}}, q};
    end
  endfunction

  function [31:0] sat16(input [31:0] v);
    reg signed [31:0] sv;
    reg signed [15:0] q;
    begin
      sv = v;
      if (sv > 32767)       q = 16'sd32767;
      else if (sv < -32768) q = -16'sd32768;
      else                  q = sv[15:0];
      sat16 = {{16{q[15]}}, q};
    end
  endfunction

  // ---------------------------------------------------------------- status
  wire [31:0] status_val =
      (f_sample_valid ? (32'd1 << `ST_SAMPLE_VALID) : 32'd0) |
      (f_filter_init  ? (32'd1 << `ST_FILTER_INIT)  : 32'd0) |
      (f_nack         ? (32'd1 << `ST_NACK_ERR)     : 32'd0) |
      (f_timeout      ? (32'd1 << `ST_TIMEOUT_ERR)  : 32'd0) |
      (f_range        ? (32'd1 << `ST_RANGE_ERR)    : 32'd0) |
      (alarm_active_lo ? (32'd1 << `ST_ALARM_LOW_WARN)  : 32'd0) |
      (alarm_active_hi ? (32'd1 << `ST_ALARM_HIGH_WARN) : 32'd0) |
      (alarm_any       ? (32'd1 << `ST_ANY_ALARM)       : 32'd0) |
      (alarm_latch_lo  ? (32'd1 << `ST_LATCH_LOW_WARN)  : 32'd0) |
      (alarm_latch_hi  ? (32'd1 << `ST_LATCH_HIGH_WARN) : 32'd0);

  function [31:0] read_reg(input [8:0] addr);
    begin
      if (addr > 9'h0FC) begin
        read_reg = 32'h0;              // out-of-range address
      end else begin
        case (addr[7:0])
          `ADDR_ID:              read_reg = `DEVICE_ID;
          `ADDR_CTRL:            read_reg = r_ctrl;
          `ADDR_STATUS:          read_reg = status_val;
          `ADDR_SAMPLE_PERIOD:   read_reg = r_sample_period;
          `ADDR_I2C_CFG:         read_reg = r_i2c_cfg;
          `ADDR_TEMP_RAW:        read_reg = r_temp_raw;
          `ADDR_TEMP_FILTERED:   read_reg = r_temp_filtered;
          `ADDR_TEMP_MIN:        read_reg = r_temp_min;
          `ADDR_TEMP_MAX:        read_reg = r_temp_max;
          `ADDR_ALARM_LOW_WARN:  read_reg = r_alarm_low_warn;
          `ADDR_ALARM_HIGH_WARN: read_reg = r_alarm_high_warn;
          `ADDR_ALARM_CFG:       read_reg = r_alarm_cfg;
          `ADDR_SAMPLE_CNT:      read_reg = r_sample_cnt;
          `ADDR_ERROR_CNT:       read_reg = r_error_cnt;
          `ADDR_SCRATCH:         read_reg = r_scratch;
          default:               read_reg = 32'h0;   // removed register
        endcase
      end
    end
  endfunction

  // ---------------------------------------------------------------- UART
  wire [7:0] rx_data;
  wire       rx_valid;
  uart_rx #(.CLK_HZ(CLK_HZ), .BAUD(BAUD)) u_rx (
    .clk(clk), .rst_n(rst_n), .rx(rx), .data(rx_data), .valid(rx_valid));

  reg  [7:0] tx_data;
  reg        tx_start;
  wire       tx_busy;
  uart_tx #(.CLK_HZ(CLK_HZ), .BAUD(BAUD)) u_tx (
    .clk(clk), .rst_n(rst_n), .data(tx_data), .start(tx_start),
    .tx(tx), .busy(tx_busy));

  // frame parser: header then 4 data bytes (write) or immediate read
  reg [2:0]  br_state;                 // 0 = header, 1..4 = data bytes
  reg [8:0]  br_addr;
  reg [23:0] br_data;
  reg        wr_en;
  reg [8:0]  wr_addr;
  reg [31:0] wr_data;
  reg        rd_req;
  reg [8:0]  rd_addr;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      br_state <= 3'd0; br_addr <= 9'd0; br_data <= 24'd0;
      wr_en <= 1'b0; wr_addr <= 9'd0; wr_data <= 32'd0;
      rd_req <= 1'b0; rd_addr <= 9'd0;
    end else begin
      wr_en  <= 1'b0;
      rd_req <= 1'b0;
      if (rx_valid) begin
        if (br_state == 3'd0) begin
          br_addr <= {rx_data[6:0], 2'b00};
          if (rx_data[7]) begin
            br_state <= 3'd1;
          end else begin
            rd_req  <= 1'b1;
            rd_addr <= {rx_data[6:0], 2'b00};
          end
        end else begin
          case (br_state)
            3'd1: br_data[7:0]   <= rx_data;
            3'd2: br_data[15:8]  <= rx_data;
            3'd3: br_data[23:16] <= rx_data;
            default: ;
          endcase
          if (br_state == 3'd4) begin
            wr_en   <= 1'b1;
            wr_addr <= br_addr;
            wr_data <= {rx_data, br_data[23:0]};
            br_state <= 3'd0;
          end else begin
            br_state <= br_state + 3'd1;
          end
        end
      end
    end
  end

  // read response: send 4 little-endian bytes (handshake on tx_busy)
  reg [31:0] resp_val;
  reg [2:0]  resp_idx;
  reg [1:0]  resp_st;      // 0 idle, 1 send, 2 wait busy high, 3 wait busy low

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      resp_val <= 32'd0; resp_idx <= 3'd0; resp_st <= 2'd0; tx_start <= 1'b0;
    end else begin
      tx_start <= 1'b0;
      case (resp_st)
        2'd0: if (rd_req) begin
                resp_val <= read_reg(rd_addr);
                resp_idx <= 3'd0;
                resp_st  <= 2'd1;
              end
        2'd1: begin
                tx_data  <= resp_val[resp_idx*8 +: 8];
                tx_start <= 1'b1;
                resp_st  <= 2'd2;
              end
        2'd2: if (tx_busy) resp_st <= 2'd3;
        2'd3: if (!tx_busy) begin
                if (resp_idx == 3'd3) resp_st <= 2'd0;
                else begin resp_idx <= resp_idx + 3'd1; resp_st <= 2'd1; end
              end
      endcase
    end
  end

  // ---------------------------------------------------------------- writes
  wire wr_is_ctrl   = wr_en && (wr_addr == `ADDR_CTRL);
  wire wr_is_status = wr_en && (wr_addr == `ADDR_STATUS);
  wire soft_reset_now   = wr_is_ctrl && wr_data[`CTRL_SOFT_RESET];
  wire clear_stats_now  = wr_is_ctrl && wr_data[`CTRL_CLEAR_STATS];
  wire sample_start_now = wr_is_ctrl && wr_data[`CTRL_SAMPLE_START];

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      r_ctrl <= `RESET_CTRL; r_sample_period <= `RESET_SAMPLE_PERIOD;
      r_i2c_cfg <= `RESET_I2C_CFG;
      r_alarm_low_warn <= `RESET_ALARM_LOW_WARN;
      r_alarm_high_warn <= `RESET_ALARM_HIGH_WARN;
      r_alarm_cfg <= `RESET_ALARM_CFG;
      r_scratch <= 32'd0;
    end else if (soft_reset_now) begin
      r_ctrl <= `RESET_CTRL; r_sample_period <= `RESET_SAMPLE_PERIOD;
      r_i2c_cfg <= `RESET_I2C_CFG;
      r_alarm_low_warn <= `RESET_ALARM_LOW_WARN;
      r_alarm_high_warn <= `RESET_ALARM_HIGH_WARN;
      r_alarm_cfg <= `RESET_ALARM_CFG;
      r_scratch <= 32'd0;
    end else if (wr_en) begin
      case (wr_addr)
        `ADDR_CTRL:            if (!wr_data[`CTRL_SOFT_RESET]) r_ctrl <= wr_data & 32'h0000_0239;
        `ADDR_SAMPLE_PERIOD:   r_sample_period <= wr_data;
        `ADDR_I2C_CFG:         r_i2c_cfg <= wr_data & 32'hFFFF_007F;
        `ADDR_ALARM_LOW_WARN:  r_alarm_low_warn  <= sat16(wr_data);
        `ADDR_ALARM_HIGH_WARN: r_alarm_high_warn <= sat16(wr_data);
        `ADDR_ALARM_CFG:       r_alarm_cfg <= wr_data & 32'h0000_FFFF;
        `ADDR_SCRATCH:         r_scratch <= wr_data;
        default: ;
      endcase
    end
  end

  // ---------------------------------------------------------------- I2C
  reg        i2c_start;
  reg [6:0]  i2c_addr;
  reg [7:0]  i2c_retry, i2c_timeout;
  wire       i2c_done, i2c_err_nack, i2c_err_timeout;
  wire [15:0] i2c_temp_word;

  i2c_master #(.CLK_HZ(CLK_HZ), .SCL_HZ(SCL_HZ)) u_i2c (
    .clk(clk), .rst_n(rst_n),
    .start(i2c_start), .slave_addr(i2c_addr),
    .retry_count(i2c_retry), .timeout_cycles(i2c_timeout),
    .busy(), .done(i2c_done),
    .err_nack(i2c_err_nack), .err_timeout(i2c_err_timeout),
    .temp_word(i2c_temp_word),
    .sda_i(sda_i), .sda_oe(sda_oe), .scl_oe(scl_oe));

  // ---------------------------------------------------------------- EMA
  wire               ema_valid;
  wire signed [15:0] ema_x, ema_y;
  wire               ema_primed;

  ema_filter #(.SHIFT(`EMA_SHIFT)) u_ema (
    .clk(clk), .rst_n(rst_n), .valid(ema_valid),
    .filter_en(r_ctrl[`CTRL_FILTER_EN]), .ema_en(r_ctrl[`CTRL_EMA_EN]),
    .x(ema_x), .y(ema_y), .primed(ema_primed));

  // ---------------------------------------------------------------- alarm
  wire signed [15:0] hyst_q = $signed({4'b0, r_alarm_cfg[7:0], 4'b0});
  wire               alarm_valid;
  wire               alarm_active_lo, alarm_active_hi;
  wire               alarm_latch_lo, alarm_latch_hi, alarm_any;
  wire               w1c_lo = wr_is_status && wr_data[`ST_LATCH_LOW_WARN];
  wire               w1c_hi = wr_is_status && wr_data[`ST_LATCH_HIGH_WARN];

  alarm_engine u_alarm (
    .clk(clk), .rst_n(rst_n), .valid(alarm_valid),
    .alarm_en(r_ctrl[`CTRL_ALARM_EN]),
    .temp(ema_y),
    .low_thr(r_alarm_low_warn[15:0]), .high_thr(r_alarm_high_warn[15:0]),
    .hyst(hyst_q), .debounce_in(r_alarm_cfg[15:8]),
    .w1c_lo(w1c_lo), .w1c_hi(w1c_hi),
    .active_lo(alarm_active_lo), .active_hi(alarm_active_hi),
    .latch_lo(alarm_latch_lo), .latch_hi(alarm_latch_hi),
    .any_alarm(alarm_any));

  assign alarm_lo = alarm_active_lo;
  assign alarm_hi = alarm_active_hi;

  // ---------------------------------------------------------------- scheduler
  wire cont_en = r_ctrl[`CTRL_ENABLE] && r_ctrl[`CTRL_CONT_MODE];
  reg [15:0] ms_div;
  reg [31:0] ms_cnt;
  wire ms_tick = (ms_div >= (CLK_HZ/1000 - 1));
  wire [31:0] period_ms = (r_sample_period == 32'd0) ? 32'd1 : r_sample_period;
  wire cont_trigger = cont_en && ms_tick && (ms_cnt + 32'd1 >= period_ms);

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin ms_div <= 16'd0; ms_cnt <= 32'd0; end
    else if (!cont_en) begin ms_div <= 16'd0; ms_cnt <= 32'd0; end
    else if (ms_tick) begin
      ms_div <= 16'd0;
      ms_cnt <= (ms_cnt + 32'd1 >= period_ms) ? 32'd0 : ms_cnt + 32'd1;
    end else begin
      ms_div <= ms_div + 16'd1;
    end
  end

  // ---------------------------------------------------------------- sequencer
  localparam [2:0]
    Q_IDLE = 3'd0, Q_I2C = 3'd1, Q_RAW = 3'd2,
    Q_FILTER = 3'd3, Q_UPDATE = 3'd4, Q_DONE = 3'd5;

  reg [2:0] qstate;
  reg signed [15:0] raw_q_r;

  assign ema_valid   = (qstate == Q_FILTER);
  assign alarm_valid = (qstate == Q_UPDATE);
  assign ema_x       = raw_q_r;

  wire signed [15:0] raw_q = decode_temp(i2c_temp_word);

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      qstate <= Q_IDLE;
      i2c_start <= 1'b0;
      raw_q_r <= 16'sd0;
      r_temp_raw <= 32'd0; r_temp_filtered <= 32'd0;
      r_temp_min <= 32'd0; r_temp_max <= 32'd0;
      r_sample_cnt <= 32'd0; r_error_cnt <= 32'd0;
      f_sample_valid <= 1'b0; f_filter_init <= 1'b0;
      f_nack <= 1'b0; f_timeout <= 1'b0; f_range <= 1'b0;
      have_stats <= 1'b0; min_q <= 16'sd0; max_q <= 16'sd0;
    end else begin
      i2c_start    <= 1'b0;

      // W1C clears
      if (wr_is_status) begin
        if (wr_data[`ST_NACK_ERR])    f_nack    <= 1'b0;
        if (wr_data[`ST_TIMEOUT_ERR]) f_timeout <= 1'b0;
        if (wr_data[`ST_RANGE_ERR])   f_range   <= 1'b0;
      end

      // CLEAR_STATS
      if (clear_stats_now) begin
        r_temp_min <= 32'd0; r_temp_max <= 32'd0;
        r_sample_cnt <= 32'd0; r_error_cnt <= 32'd0;
        have_stats <= 1'b0; min_q <= 16'sd0; max_q <= 16'sd0;
      end

      // SOFT_RESET
      if (soft_reset_now) begin
        qstate <= Q_IDLE;
        r_temp_raw <= 32'd0; r_temp_filtered <= 32'd0;
        r_temp_min <= 32'd0; r_temp_max <= 32'd0;
        r_sample_cnt <= 32'd0; r_error_cnt <= 32'd0;
        f_sample_valid <= 1'b0; f_filter_init <= 1'b0;
        f_nack <= 1'b0; f_timeout <= 1'b0; f_range <= 1'b0;
        have_stats <= 1'b0; min_q <= 16'sd0; max_q <= 16'sd0;
      end else begin
        case (qstate)
          Q_IDLE: begin
            if (r_ctrl[`CTRL_ENABLE] && (sample_start_now || cont_trigger)) begin
              i2c_addr    <= r_i2c_cfg[6:0];
              i2c_retry   <= r_i2c_cfg[23:16];
              i2c_timeout <= r_i2c_cfg[31:24];
              i2c_start   <= 1'b1;
              qstate      <= Q_I2C;
            end
          end

          Q_I2C: begin
            if (i2c_done) begin
              if (i2c_err_nack) begin
                f_nack <= 1'b1;
                r_error_cnt <= r_error_cnt + 32'd1;
                qstate <= Q_DONE;
              end else if (i2c_err_timeout) begin
                f_timeout <= 1'b1;
                r_error_cnt <= r_error_cnt + 32'd1;
                qstate <= Q_DONE;
              end else begin
                qstate <= Q_RAW;
              end
            end
          end

          Q_RAW: begin
            raw_q_r    <= raw_q;
            r_temp_raw <= encode_temp(raw_q);
            if (raw_q < `SENSOR_VALID_MIN_Q || raw_q > `SENSOR_VALID_MAX_Q) begin
              f_range <= 1'b1;
              r_error_cnt <= r_error_cnt + 32'd1;
              qstate <= Q_DONE;
            end else begin
              r_sample_cnt <= r_sample_cnt + 32'd1;
              qstate <= Q_FILTER;
            end
          end

          Q_FILTER: begin
            qstate <= Q_UPDATE;
          end

          Q_UPDATE: begin
            r_temp_filtered <= encode_temp(ema_y);
            f_filter_init   <= ema_primed;
            if (!have_stats) begin
              min_q <= ema_y; max_q <= ema_y; have_stats <= 1'b1;
            end else begin
              if (ema_y < min_q) min_q <= ema_y;
              if (ema_y > max_q) max_q <= ema_y;
            end
            r_temp_min <= encode_temp((!have_stats) ? ema_y : ((ema_y < min_q) ? ema_y : min_q));
            r_temp_max <= encode_temp((!have_stats) ? ema_y : ((ema_y > max_q) ? ema_y : max_q));
            qstate <= Q_DONE;
          end

          Q_DONE: begin
            f_sample_valid <= 1'b1;
            qstate <= Q_IDLE;
          end

          default: qstate <= Q_IDLE;
        endcase
      end
    end
  end
endmodule
