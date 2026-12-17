// ===========================================================================
// i2c_slave_model.sv -- behavioural TMP102-style I2C slave for the testbench
//
// Responds to 7-bit ADDR.  Handles: write address + pointer byte, repeated
// start + read address, then transmits a 16-bit temperature word (MSB first).
// SDA is driven combinationally so the first transmit bit is valid as soon as
// the read address is acknowledged.
// ===========================================================================
`timescale 1ns/1ps

module i2c_slave_model #(
  parameter [6:0] ADDR = 7'h48
)(
  input  wire        clk,
  input  wire        rst_n,
  input  wire        scl,
  input  wire        sda_in,
  output wire        sda_oe,       // 1 = pull SDA low
  input  wire [15:0] temp_word
);
  reg scl_r, sda_r;
  wire scl_rise = scl & ~scl_r;
  wire scl_fall = ~scl & scl_r;
  wire start_cond = scl & scl_r & sda_r & ~sda_in;
  wire stop_cond  = scl & scl_r & ~sda_r & sda_in;

  localparam [2:0] IDLE = 3'd0, RX = 3'd1, ACK = 3'd2, TX = 3'd3, ACKIN = 3'd4;

  reg [2:0] st;
  reg [3:0] bcnt;
  reg [7:0] sr;
  reg [7:0] txsh;
  reg [3:0] txn;
  reg       accept, rd_mode, first, ack_drive;
  reg [1:0] tx_count;

  wire [7:0] newbyte = {sr[6:0], sda_in};

  // SDA driven combinationally: ACK bit, or the current transmit bit.
  assign sda_oe = (st == TX) ? ~txsh[7] : (ack_drive ? accept : 1'b0);

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      st <= IDLE; bcnt <= 0; sr <= 0; txsh <= 0; txn <= 0;
      accept <= 0; rd_mode <= 0; first <= 1; ack_drive <= 0; tx_count <= 0;
      scl_r <= 1; sda_r <= 1;
    end else begin
      scl_r <= scl; sda_r <= sda_in;
      if (start_cond) begin
        st <= RX; bcnt <= 0; sr <= 0; ack_drive <= 0; rd_mode <= 0; first <= 1;
      end else if (stop_cond) begin
        st <= IDLE; ack_drive <= 0;
      end else begin
        case (st)
          RX: begin
            if (scl_rise) begin
              sr   <= newbyte;
              bcnt <= bcnt + 1;
              if (bcnt == 7) begin
                if (first) begin
                  accept  <= (newbyte[7:1] == ADDR);
                  rd_mode <= newbyte[0];
                  first   <= 1'b0;
                end else begin
                  accept <= 1'b1;
                end
                st <= ACK;
              end
            end
          end

          ACK: begin
            if (scl_fall) begin
              if (!ack_drive) begin
                ack_drive <= 1'b1;                 // drive ACK for this bit
              end else begin
                ack_drive <= 1'b0;
                if (rd_mode) begin
                  txsh     <= temp_word[15:8];
                  txn      <= 0;
                  tx_count <= 2'd0;
                  st       <= TX;
                end else begin
                  st   <= RX;
                  bcnt <= 0;
                  sr   <= 0;
                end
              end
            end
          end

          TX: begin
            if (scl_fall) begin
              if (txn < 4'd7) begin
                txsh <= {txsh[6:0], 1'b0};
                txn  <= txn + 1;
              end else begin
                st <= ACKIN;
              end
            end
          end

          ACKIN: begin
            if (scl_fall) begin
              if (tx_count == 2'd0) begin
                txsh     <= temp_word[7:0];
                txn      <= 0;
                tx_count <= 2'd1;
                st       <= TX;
              end else begin
                st <= IDLE;
              end
            end
          end

          default: st <= IDLE;
        endcase
      end
    end
  end
endmodule
