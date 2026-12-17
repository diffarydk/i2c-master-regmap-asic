// ===========================================================================
// fpga_top.sv -- Wrapper top-level khusus FPGA Cyclone V (Quartus)
// Core cold_chain_monitor di src/ tidak diubah (bebas kode vendor).
// ===========================================================================
module fpga_top (
    input  wire CLOCK_50,    // Clock oscillator 50 MHz bawaan board
    input  wire KEY0_RST_N,  // Tombol reset aktif-low (KEY[0])
    input  wire UART_RX,     // Pin GPIO untuk RX dari USB-UART
    output wire UART_TX,     // Pin GPIO untuk TX ke USB-UART
    inout  wire I2C_SDA,     // Pin GPIO SDA (open-drain, perlu pull-up eksternal)
    inout  wire I2C_SCL,     // Pin GPIO SCL (open-drain, perlu pull-up eksternal)
    output wire LED_ALARM_HI,// LED indikator alarm panas (high_warn)
    output wire LED_ALARM_LO,// LED indikator alarm dingin (low_warn)
    output wire LED_HEARTBEAT// LED opsional tanda clock hidup
);
    // Sinkronisasi reset 2 flip-flop agar stabil di domain clock board
    reg rst_sync1, rst_sync2;
    always @(posedge CLOCK_50 or negedge KEY0_RST_N) begin
        if (!KEY0_RST_N) begin
            rst_sync1 <= 1'b0;
            rst_sync2 <= 1'b0;
        end else begin
            rst_sync1 <= 1'b1;
            rst_sync2 <= rst_sync1;
        end
    end

    // Buffer open-drain untuk I2C (sesuai src/i2c_master.sv: oe=1 -> tarik LOW)
    wire sda_oe, scl_oe;
    wire sda_i;
    assign I2C_SDA = sda_oe ? 1'b0 : 1'bz;
    assign I2C_SCL = scl_oe ? 1'b0 : 1'bz;
    assign sda_i   = I2C_SDA;

    // Instansiasi core portabel (TIDAK DIUBAH)
    cold_chain_monitor #(
        .CLK_HZ(50_000_000),
        .SCL_HZ(100_000),
        .BAUD  (115200)
    ) u_core (
        .clk      (CLOCK_50),
        .rst_n    (rst_sync2),
        .rx       (UART_RX),
        .tx       (UART_TX),
        .sda_i    (sda_i),
        .sda_oe   (sda_oe),
        .scl_oe   (scl_oe),
        .alarm_hi (LED_ALARM_HI),
        .alarm_lo (LED_ALARM_LO)
    );

    // Indikator sederhana bahwa clock 50 MHz berjalan (~1.5 Hz kedip)
    reg [24:0] hb_cnt;
    always @(posedge CLOCK_50 or negedge rst_sync2) begin
        if (!rst_sync2) hb_cnt <= 25'd0;
        else            hb_cnt <= hb_cnt + 25'd1;
    end
    assign LED_HEARTBEAT = hb_cnt[24];
endmodule
