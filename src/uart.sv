// ===========================================================================
// uart.sv -- 8N1 UART receiver and transmitter
//
// Byte-level, matches the golden model's byte stream (115200 8N1).  The exact
// baud divider is CLK_HZ/BAUD; the receiver oversamples at the bit centre.
// ===========================================================================
`timescale 1ns/1ps

// ---------------------------------------------------------------------------
// Receiver
// ---------------------------------------------------------------------------
module uart_rx #(
  parameter integer CLK_HZ = 50_000_000,
  parameter integer BAUD   = 115200
)(
  input  wire       clk,
  input  wire       rst_n,
  input  wire       rx,
  output reg  [7:0] data,
  output reg        valid
);
  localparam [15:0] DIV  = CLK_HZ / BAUD;   // clocks per bit
  localparam [15:0] HALF = DIV / 2;

  localparam [1:0] S_IDLE = 2'd0, S_START = 2'd1, S_DATA = 2'd2, S_STOP = 2'd3;

  reg [1:0]  state;
  reg [15:0] cnt;
  reg [3:0]  bitidx;
  reg [7:0]  shreg;
  reg        rx_sync, rx_prev;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state <= S_IDLE; cnt <= 0; bitidx <= 0; shreg <= 0;
      valid <= 1'b0; rx_sync <= 1'b1; rx_prev <= 1'b1;
    end else begin
      rx_sync <= rx;
      rx_prev <= rx_sync;
      valid   <= 1'b0;
      case (state)
        S_IDLE: begin
          if (rx_prev && !rx_sync) begin   // falling edge = start bit
            cnt   <= HALF;
            state <= S_START;
          end
        end
        S_START: begin
          if (cnt == 0) begin
            if (!rx_sync) begin            // confirm start
              cnt    <= DIV;
              bitidx <= 0;
              state  <= S_DATA;
            end else begin
              state <= S_IDLE;             // glitch
            end
          end else begin
            cnt <= cnt - 1;
          end
        end
        S_DATA: begin
          if (cnt == 0) begin
            shreg <= {rx_sync, shreg[7:1]};   // LSB first
            if (bitidx == 7) begin
              state <= S_STOP;
              cnt   <= DIV;
            end else begin
              bitidx <= bitidx + 1;
              cnt    <= DIV;
            end
          end else begin
            cnt <= cnt - 1;
          end
        end
        S_STOP: begin
          if (cnt == 0) begin
            data  <= shreg;
            valid <= 1'b1;
            state <= S_IDLE;
          end else begin
            cnt <= cnt - 1;
          end
        end
      endcase
    end
  end
endmodule

// ---------------------------------------------------------------------------
// Transmitter
// ---------------------------------------------------------------------------
module uart_tx #(
  parameter integer CLK_HZ = 50_000_000,
  parameter integer BAUD   = 115200
)(
  input  wire       clk,
  input  wire       rst_n,
  input  wire [7:0] data,
  input  wire       start,
  output reg        tx,
  output reg        busy
);
  localparam [15:0] DIV = CLK_HZ / BAUD;

  localparam [0:0] S_IDLE = 1'b0, S_SEND = 1'b1;

  reg [0:0]  state;
  reg [15:0] cnt;
  reg [3:0]  bitidx;
  reg [9:0]  shreg;   // {stop=1, data[7:0], start=0}

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state <= S_IDLE; tx <= 1'b1; busy <= 1'b0;
      cnt <= 0; bitidx <= 0; shreg <= 10'h3FF;
    end else begin
      case (state)
        S_IDLE: begin
          tx <= 1'b1; busy <= 1'b0;
          if (start) begin
            shreg  <= {1'b1, data, 1'b0};
            cnt    <= DIV;
            bitidx <= 0;
            busy   <= 1'b1;
            state  <= S_SEND;
          end
        end
        S_SEND: begin
          if (cnt == 0) begin
            tx    <= shreg[0];
            shreg <= {1'b1, shreg[9:1]};
            if (bitidx == 9) begin
              state <= S_IDLE;
              busy  <= 1'b0;
            end else begin
              bitidx <= bitidx + 1;
              cnt    <= DIV;
            end
          end else begin
            cnt <= cnt - 1;
          end
        end
      endcase
    end
  end
endmodule
