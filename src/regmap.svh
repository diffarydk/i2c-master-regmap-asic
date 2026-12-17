// ===========================================================================
// regmap.svh -- register map / bit definitions for the cold-chain I2C monitor
//
// Mirrors golden_model/regmap.py.  All registers are 32-bit, word-aligned
// (address is a multiple of 4).  Temperature values are signed Q8.8 stored
// sign-extended in bits [15:0].
// ===========================================================================
`ifndef REGMAP_SVH
`define REGMAP_SVH

// -- Register addresses (8-bit, word-aligned) -------------------------------
`define ADDR_ID               8'h00
`define ADDR_CTRL             8'h04
`define ADDR_STATUS           8'h08
`define ADDR_SAMPLE_PERIOD    8'h0C
`define ADDR_I2C_CFG          8'h10
`define ADDR_TEMP_RAW         8'h20
`define ADDR_TEMP_FILTERED    8'h28
`define ADDR_TEMP_MIN         8'h34
`define ADDR_TEMP_MAX         8'h38
`define ADDR_ALARM_LOW_WARN   8'h3C
`define ADDR_ALARM_HIGH_WARN  8'h40
`define ADDR_ALARM_CFG        8'h4C
`define ADDR_SAMPLE_CNT       8'h58
`define ADDR_ERROR_CNT        8'h5C
`define ADDR_SCRATCH          8'hFC

`define DEVICE_ID             32'h43434831   // ASCII "CCH1"

// -- Reset values -----------------------------------------------------------
`define RESET_CTRL            32'h0000_0230   // FILTER_EN|ALARM_EN|EMA_EN
`define RESET_SAMPLE_PERIOD   32'd1000
`define RESET_I2C_CFG         32'h6402_0048   // addr 0x48, retry 2, timeout 100
`define RESET_ALARM_LOW_WARN  32'h0000_0200   // 2.0 C
`define RESET_ALARM_HIGH_WARN 32'h0000_0800   // 8.0 C
`define RESET_ALARM_CFG       32'h0000_0308   // hyst 8, debounce 3

// -- CTRL bits (0x04) -------------------------------------------------------
`define CTRL_ENABLE           0
`define CTRL_SOFT_RESET       1     // W1P
`define CTRL_SAMPLE_START     2     // W1P
`define CTRL_CONT_MODE        3
`define CTRL_FILTER_EN        4
`define CTRL_ALARM_EN         5
`define CTRL_CLEAR_STATS      8     // W1P
`define CTRL_EMA_EN           9

// -- STATUS bits (0x08) -----------------------------------------------------
`define ST_SAMPLE_VALID       1
`define ST_FILTER_INIT        2
`define ST_NACK_ERR           3     // W1C
`define ST_TIMEOUT_ERR        4     // W1C
`define ST_RANGE_ERR          5     // W1C
`define ST_ALARM_LOW_WARN     9
`define ST_ALARM_HIGH_WARN    10
`define ST_ANY_ALARM          13
`define ST_LATCH_LOW_WARN     16    // W1C
`define ST_LATCH_HIGH_WARN    17    // W1C

// -- I2C_CFG fields (0x10) --------------------------------------------------
`define I2C_ADDR_LSB          0
`define I2C_RETRY_LSB         16
`define I2C_TIMEOUT_LSB       24

// -- ALARM_CFG fields (0x4C) ------------------------------------------------
`define ALARM_HYST_LSB        0
`define ALARM_DEBOUNCE_LSB    8

// -- Constants --------------------------------------------------------------
`define EMA_SHIFT             3
`define TEMP_Q_SCALE          256
`define SENSOR_VALID_MIN_Q    (-100 * `TEMP_Q_SCALE)   // -25600
`define SENSOR_VALID_MAX_Q    ( 150 * `TEMP_Q_SCALE)   //  38400

`endif // REGMAP_SVH
