// ===========================================================================
// tb_cold_chain_monitor.sv -- self-checking testbench for cold_chain_monitor
//
// Drives the DUT over UART (register access) and over I2C (a behavioural
// TMP102 slave).  SCL/BAUD are scaled up for simulation speed; the logic is
// identical to the 100 kHz / 115200 baud configuration.
// ===========================================================================
`timescale 1ns/1ps
`include "regmap.svh"

module tb_cold_chain_monitor;
  localparam CLK_HZ = 50_000_000;
  localparam SCL_HZ = 1_000_000;     // scaled for simulation
  localparam BAUD   = 1_000_000;     // scaled for simulation
  localparam integer BIT_NS = 1000;  // 1/BAUD in ns

  reg clk = 1'b0;
  always #10 clk = ~clk;             // 50 MHz

  reg  rst_n = 1'b0;
  reg  rx = 1'b1;
  wire tx;
  wire sda_oe, scl_oe, alarm_hi, alarm_lo;

  wire scl = scl_oe ? 1'b0 : 1'b1;
  reg  sl_sda_oe;
  wire sda = (sda_oe ? 1'b0 : 1'b1) & (sl_sda_oe ? 1'b0 : 1'b1);
  wire sda_i = sda;

  cold_chain_monitor #(.CLK_HZ(CLK_HZ), .SCL_HZ(SCL_HZ), .BAUD(BAUD)) dut (
    .clk(clk), .rst_n(rst_n), .rx(rx), .tx(tx),
    .sda_i(sda_i), .sda_oe(sda_oe), .scl_oe(scl_oe),
    .alarm_hi(alarm_hi), .alarm_lo(alarm_lo));

  reg [15:0] sl_temp = 16'h0400;
  i2c_slave_model #(.ADDR(7'h48)) slave (
    .clk(clk), .rst_n(rst_n), .scl(scl), .sda_in(sda),
    .sda_oe(sl_sda_oe), .temp_word(sl_temp));

  integer errors = 0;
  integer checks = 0;
  reg [7:0] rxb;

  task check(input [31:0] got, input [31:0] exp, input [127:0] name);
    begin
      checks = checks + 1;
      if (got !== exp) begin
        errors = errors + 1;
        $display("  FAIL %0s: got 0x%08X exp 0x%08X (t=%0t)", name, got, exp, $time);
      end else begin
        $display("  PASS %0s: 0x%08X", name, got);
      end
    end
  endtask

  task uart_send(input [7:0] b);
    integer i;
    begin
      rx = 1'b0; #(BIT_NS);
      for (i=0;i<8;i=i+1) begin rx = (b >> i) & 1'b1; #(BIT_NS); end
      rx = 1'b1; #(BIT_NS);
    end
  endtask

  task uart_recv(output [7:0] b);
    integer i;
    begin
      b = 8'h00;
      @(negedge tx);
      #(BIT_NS + BIT_NS/2);
      for (i=0;i<8;i=i+1) begin
        if (tx) b = b | (8'h01 << i);
        #(BIT_NS);
      end
    end
  endtask

  task reg_write(input [7:0] addr, input [31:0] data);
    begin
      uart_send(8'h80 | (addr >> 2));
      uart_send(data[7:0]);
      uart_send(data[15:8]);
      uart_send(data[23:16]);
      uart_send(data[31:24]);
    end
  endtask

  task reg_read(input [7:0] addr, output [31:0] val);
    reg [7:0] b0,b1,b2,b3;
    begin
      uart_send(addr >> 2);
      uart_recv(b0); uart_recv(b1); uart_recv(b2); uart_recv(b3);
      val = {b3,b2,b1,b0};
    end
  endtask

  task do_sample(input [15:0] word);
    begin
      sl_temp = word;
      reg_write(`ADDR_CTRL, 32'h0000_0231 | (32'd1 << `CTRL_SAMPLE_START));
      #(70000);   // wait for the I2C transaction to finish
    end
  endtask

  reg [31:0] rdval;
  integer i;

  initial begin
    $dumpfile("ccm.vcd");
    $dumpvars(0, tb_cold_chain_monitor);
    rst_n = 1'b0;
    #200 rst_n = 1'b1;
    #2000;

    $display("== register access ==");
    reg_read(`ADDR_ID, rdval);
    check(rdval, `DEVICE_ID, "ID");

    reg_write(`ADDR_SCRATCH, 32'h11223344);
    reg_read(`ADDR_SCRATCH, rdval);
    check(rdval, 32'h11223344, "SCRATCH");

    reg_read(`ADDR_ALARM_LOW_WARN, rdval);
    check(rdval, 32'h0000_0200, "ALARM_LOW_WARN reset");
    reg_read(`ADDR_ALARM_HIGH_WARN, rdval);
    check(rdval, 32'h0000_0800, "ALARM_HIGH_WARN reset");

    $display("== UART out-of-range read ==");
    uart_send(8'h40);                       // addr 0x100 (> 0xFC)
    uart_recv(rxb); uart_recv(rxb); uart_recv(rxb); uart_recv(rxb);
    check({rxb,rxb,rxb,rxb}, 32'h0000_0000, "OOR read");

    $display("== sample pipeline ==");
    reg_write(`ADDR_CTRL, 32'h0000_0231);   // ENABLE|FILTER_EN|ALARM_EN|EMA_EN
    do_sample(16'h0400);                    // 4.0 C
    reg_read(`ADDR_TEMP_RAW, rdval);
    check(rdval, 32'h0000_0400, "TEMP_RAW@4.0");
    reg_read(`ADDR_TEMP_FILTERED, rdval);
    check(rdval, 32'h0000_0400, "TEMP_FILTERED@4.0");

    $display("== EMA convergence 4.0 -> 8.0 (70 samples) ==");
    for (i=0;i<70;i=i+1) do_sample(16'h0800);
    reg_read(`ADDR_TEMP_FILTERED, rdval);
    check(rdval, 32'h0000_0800, "EMA->8.0");
    reg_read(`ADDR_STATUS, rdval);
    check(rdval & (32'd1<<`ST_ALARM_HIGH_WARN), (32'd1<<`ST_ALARM_HIGH_WARN), "HIGH_WARN");
    check(alarm_hi, 1'b1, "alarm_hi pin");

    $display("== configurable threshold ==");
    reg_write(`ADDR_ALARM_HIGH_WARN, 32'h0000_0500);
    reg_read(`ADDR_ALARM_HIGH_WARN, rdval);
    check(rdval, 32'h0000_0500, "ALARM_HIGH_WARN write");

    $display("== W1C latch clear ==");
    reg_write(`ADDR_STATUS, (32'd1<<`ST_LATCH_HIGH_WARN));
    reg_read(`ADDR_STATUS, rdval);
    check(rdval & (32'd1<<`ST_LATCH_HIGH_WARN), 32'h0, "LATCH_HIGH_WARN W1C");

    $display("---- checks=%0d errors=%0d ----", checks, errors);
    if (errors == 0) $display("RESULT: PASS");
    else             $display("RESULT: FAIL");
    $finish;
  end

  initial begin
    #50_000_000;   // 50 ms guard
    $display("TIMEOUT");
    $finish;
  end
endmodule
