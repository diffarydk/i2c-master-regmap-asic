// ===========================================================================
// i2c_master.sv -- byte-level I2C master for a TMP102-style sensor
//
// Sequence per attempt:
//   START, send {addr,0}, ACK, send pointer 0x00, ACK,
//   repeated START, send {addr,1}, ACK, read byte0 (ACK), read byte1 (NACK),
//   STOP.
//
// NACK and watchdog timeout retry up to retry_count+1 attempts (matching the
// golden model).  SCL is generated at SCL_HZ from CLK_HZ; the bus is
// open-drain (scl_oe/sda_oe = 1 pulls the line low).
// ===========================================================================
`timescale 1ns/1ps

module i2c_master #(
  parameter integer CLK_HZ = 50_000_000,
  parameter integer SCL_HZ = 100_000
)(
  input  wire       clk,
  input  wire       rst_n,
  // control
  input  wire       start,          // 1-cycle pulse
  input  wire [6:0] slave_addr,
  input  wire [7:0] retry_count,
  input  wire [7:0] timeout_cycles, // watchdog limit, in bit periods
  output reg        busy,
  output reg        done,           // 1-cycle pulse when finished
  output reg        err_nack,
  output reg        err_timeout,
  output reg [15:0] temp_word,      // 2 bytes read, MSB first
  // I2C pins (open-drain)
  input  wire       sda_i,
  output wire       sda_oe,
  output wire       scl_oe
);
  localparam integer QDIV = CLK_HZ / (4 * SCL_HZ);     // quarter period, 125
  localparam [15:0]  BITMAX = 4 * QDIV - 1;            // 499
  localparam [15:0]  HALF   = 2 * QDIV;

  localparam [3:0]
    S_IDLE   = 4'd0, S_START  = 4'd1, S_SEND = 4'd2, S_ACK  = 4'd3,
    S_RSTART = 4'd4, S_RECV   = 4'd5, S_SACK = 4'd6, S_STOP = 4'd7,
    S_DONE   = 4'd8;

  reg [3:0]  state;
  reg [15:0] t;
  reg [3:0]  bit_idx;
  reg [2:0]  byte_step;      // 0 addr+W, 1 pointer, 2 addr+R, 3 rx0, 4 rx1
  reg [7:0]  shreg;
  reg [7:0]  temp_hi, temp_lo;
  reg [7:0]  attempt;
  reg [15:0] wd;
  reg        ack_bit, rx_bit;
  reg        err_nack_r, err_timeout_r;

  wire at2     = (t == HALF);
  wire bit_end = (t == BITMAX);

  wire [7:0] rx_byte = {shreg[6:0], rx_bit};

  // -- SCL / SDA combinational drive ----------------------------------------
  reg sda_oe_r, scl_oe_r;
  always @* begin
    case (state)
      S_SEND, S_ACK, S_RECV, S_SACK:
        scl_oe_r = (t < HALF) ? 1'b1 : 1'b0;   // low then high
      S_RSTART:
        scl_oe_r = (t < QDIV) ? 1'b1 : 1'b0;   // brief low, then high for the start
      default:
        scl_oe_r = 1'b0;                        // released (high): IDLE/START/STOP
    endcase
  end

  always @* begin
    case (state)
      S_START:  sda_oe_r = (t < HALF) ? 1'b0 : 1'b1;   // high -> low
      S_RSTART: sda_oe_r = (t < HALF) ? 1'b0 : 1'b1;   // high -> low
      S_SEND:   sda_oe_r = ~shreg[7];                   // drive bit (0 pulls low)
      S_ACK:    sda_oe_r = 1'b0;                        // release, read ACK
      S_RECV:   sda_oe_r = 1'b0;                        // release
      S_SACK:   sda_oe_r = (byte_step == 3) ? 1'b1 : 1'b0; // ACK / NACK
      S_STOP:   sda_oe_r = (t < HALF) ? 1'b1 : 1'b0;   // low -> high
      default:  sda_oe_r = 1'b0;
    endcase
  end

  assign sda_oe = sda_oe_r;
  assign scl_oe = scl_oe_r;

  wire [15:0] wd_limit = (timeout_cycles == 8'd0) ? 16'd1 : {8'b0, timeout_cycles};

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state <= S_IDLE; t <= 0; bit_idx <= 0; byte_step <= 0; shreg <= 0;
      temp_hi <= 0; temp_lo <= 0; temp_word <= 0; attempt <= 0; wd <= 0;
      ack_bit <= 0; rx_bit <= 0; busy <= 0; done <= 0;
      err_nack <= 0; err_timeout <= 0; err_nack_r <= 0; err_timeout_r <= 0;
    end else begin
      done <= 1'b0;

      // quarter / bit timing
      if (bit_end) t <= 16'd0; else t <= t + 16'd1;

      // sample SDA in the high phase
      if (at2) begin
        if (state == S_ACK)  ack_bit <= sda_i;
        if (state == S_RECV) rx_bit  <= sda_i;
      end

      // watchdog (bit periods)
      if (state != S_IDLE && state != S_DONE) begin
        if (bit_end) wd <= wd + 16'd1;
        if (bit_end && (wd >= wd_limit)) begin
          err_timeout_r <= 1'b1;
          state <= S_STOP;
          t     <= 16'd0;
        end
      end

      case (state)
        S_IDLE: begin
          busy <= 1'b0;
          if (start) begin
            state <= S_START; t <= 16'd0;
            busy <= 1'b1; done <= 1'b0;
            err_nack <= 1'b0; err_timeout <= 1'b0;
            err_nack_r <= 1'b0; err_timeout_r <= 1'b0;
            attempt <= 8'd0; byte_step <= 3'd0; bit_idx <= 4'd0; wd <= 16'd0;
          end
        end

        S_START: begin
          if (bit_end) begin
            t <= 16'd0;
            state <= S_SEND;
            shreg <= {slave_addr, 1'b0};
            bit_idx <= 4'd0;
          end
        end

        S_SEND: begin
          if (bit_end) begin
            t <= 16'd0;
            if (bit_idx == 4'd7) begin
              state <= S_ACK;
            end else begin
              shreg   <= {shreg[6:0], 1'b0};
              bit_idx <= bit_idx + 4'd1;
            end
          end
        end

        S_ACK: begin
          if (bit_end) begin
            t <= 16'd0;
            if (ack_bit == 1'b0) begin          // ACK
              case (byte_step)
                3'd0: begin byte_step <= 3'd1; state <= S_SEND; shreg <= 8'h00; bit_idx <= 4'd0; end
                3'd1: begin byte_step <= 3'd2; state <= S_RSTART; end
                3'd2: begin byte_step <= 3'd3; state <= S_RECV; bit_idx <= 4'd0; shreg <= 8'h00; end
                default: state <= S_STOP;
              endcase
            end else begin                       // NACK
              if (attempt < retry_count) begin
                attempt <= attempt + 8'd1;
                state   <= S_START;
                byte_step <= 3'd0;
                bit_idx <= 4'd0;
                wd <= 16'd0;
              end else begin
                err_nack_r <= 1'b1;
                state <= S_STOP;
              end
            end
          end
        end

        S_RSTART: begin
          if (bit_end) begin
            t <= 16'd0;
            state <= S_SEND;
            shreg <= {slave_addr, 1'b1};
            bit_idx <= 4'd0;
          end
        end

        S_RECV: begin
          if (bit_end) begin
            t <= 16'd0;
            if (bit_idx == 4'd7) begin
              if (byte_step == 3'd3) temp_hi <= rx_byte;
              else                   temp_lo <= rx_byte;
              state <= S_SACK;
            end else begin
              shreg   <= {shreg[6:0], rx_bit};
              bit_idx <= bit_idx + 4'd1;
            end
          end
        end

        S_SACK: begin
          if (bit_end) begin
            t <= 16'd0;
            if (byte_step == 3'd3) begin
              byte_step <= 3'd4;
              state <= S_RECV;
              bit_idx <= 4'd0;
              shreg <= 8'h00;
            end else begin
              state <= S_STOP;
            end
          end
        end

        S_STOP: begin
          if (bit_end) begin
            t <= 16'd0;
            state <= S_DONE;
          end
        end

        S_DONE: begin
          temp_word <= {temp_hi, temp_lo};
          err_nack    <= err_nack_r;
          err_timeout <= err_timeout_r;
          busy <= 1'b0;
          done <= 1'b1;
          state <= S_IDLE;
        end

        default: state <= S_IDLE;
      endcase
    end
  end
endmodule
