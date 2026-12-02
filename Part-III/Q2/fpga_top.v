module fpga_top (
    input  wire        clk_100m,   // F14 (100 MHz on-board oscillator)
    input  wire        btn0_rst,   // J2  (BTN0: active-high reset)
    input  wire [15:0] sw,         // SW0..SW15 slide switches
    output wire [15:0] led,        // LED0..LED15 discrete LEDs
    output wire [7:0]  pmoda       // PmodA pins 1-4 (top row) & 7-10 (bottom row)
);
    // 1. Divide 100 MHz clock by 1024 -> ~97.66 kHz scope-friendly clock
    reg [9:0] clk_div = 10'd0;
    always @(posedge clk_100m) begin
        clk_div <= clk_div + 10'd1;
    end
    wire clk_slow = clk_div[9];

    // 2. Auto-toggle c0 every 2 cycles of clk_slow for oscilloscope captures
    reg [1:0] auto_cnt = 2'd0;
    always @(posedge clk_slow) begin
        if (btn0_rst)
            auto_cnt <= 2'd0;
        else
            auto_cnt <= auto_cnt + 2'd1;
    end
    wire c0_auto = auto_cnt[1];

    // 3. Input mux: SW15=1 -> Auto worst-case (A=0xFF, B=0x00, toggling c0)
    //               SW15=0 -> Manual switches (A_lo=SW3:0, B_lo=SW7:4, A_hi=SW11:8, c0=SW12)
    wire       auto_mode = sw[15];
    wire       simd_mode = sw[14];
    wire [7:0] a_in      = auto_mode ? 8'hFF : {sw[11:8], sw[3:0]};
    wire [7:0] b_in      = auto_mode ? 8'h00 : {4'h0,     sw[7:4]};
    wire       c0_in     = auto_mode ? c0_auto : sw[12];

    // 4. Part-I DUT: Registered 4-bit ELM Adder
    wire [3:0] s4_out;
    wire       c4_out;
    cla4_reg u_part1_4bit (
        .clk (clk_slow),
        .rst (btn0_rst),
        .a   (a_in[3:0]),
        .b   (b_in[3:0]),
        .c0  (c0_in),
        .s   (s4_out),
        .c4  (c4_out)
    );

    // 5. Part-II DUT: Registered 8-bit SIMD-Reconfigurable ELM Adder
    wire [7:0] s8_out;
    wire       c4_0_out, c8_out;
    simd_cla8_reg u_part2_8bit (
        .clk       (clk_slow),
        .rst       (btn0_rst),
        .a         (a_in),
        .b         (b_in),
        .c0        (c0_in),
        .simd_mode (simd_mode),
        .s         (s8_out),
        .c4_0      (c4_0_out),
        .c8        (c8_out)
    );

    // 6. On-board LEDs for quick visual check
    assign led[7:0]   = s8_out;     // LED0..LED7  = S[7:0]
    assign led[8]     = c4_0_out;   // LED8        = C4_0
    assign led[9]     = c8_out;     // LED9        = C8
    assign led[13:10] = 4'b0000;
    assign led[14]    = simd_mode;  // LED14       = SIMD_MODE indicator
    assign led[15]    = auto_mode;  // LED15       = Auto-test indicator

    // 7. PmodA header outputs for Oscilloscope probing
    assign pmoda[0] = clk_slow;     // Pin 1  (B13) -> CH1: Clock (~97.7 kHz)
    assign pmoda[1] = c0_in;        // Pin 2  (A13) -> CH2: Carry-in c0
    assign pmoda[2] = s4_out[3];    // Pin 3  (B14) -> Part-I 4-bit MSB sum (s3)
    assign pmoda[3] = c4_out;       // Pin 4  (A14) -> Part-I 4-bit carry-out (c4)
    assign pmoda[4] = s8_out[7];    // Pin 7  (E12) -> Part-II 8-bit MSB sum (s7)
    assign pmoda[5] = c8_out;       // Pin 8  (D12) -> Part-II 8-bit carry-out (c8)
    assign pmoda[6] = s8_out[3];    // Pin 9  (C13) -> Part-II lower-nibble MSB (s3)
    assign pmoda[7] = c4_0_out;     // Pin 10 (C14) -> Part-II lower-nibble carry (c4_0)
endmodule