`timescale 1ns/1ps

module tb_part3;
    reg        clk;
    reg        rst;

    // 4-bit DUT signals
    reg  [3:0] a4, b4;
    reg        c0_4;
    wire [3:0] s4;
    wire       c4_out;

    // 8-bit SIMD DUT signals
    reg  [7:0] a8, b8;
    reg        c0_8;
    reg        simd_mode;
    wire [7:0] s8;
    wire       c4_0_out, c8_out;

    integer err_4bit  = 0;
    integer err_8bit  = 0;
    integer err_simd1 = 0;

    // Instantiate DUTs
    cla4_reg dut_4bit (
        .clk (clk),
        .rst (rst),
        .a   (a4),
        .b   (b4),
        .c0  (c0_4),
        .s   (s4),
        .c4  (c4_out)
    );

    simd_cla8_reg dut_8bit (
        .clk       (clk),
        .rst       (rst),
        .a         (a8),
        .b         (b8),
        .c0        (c0_8),
        .simd_mode (simd_mode),
        .s         (s8),
        .c4_0      (c4_0_out),
        .c8        (c8_out)
    );

    // 100 MHz clock (Tclk = 10 ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Task: test 4-bit registered adder (input latched edge N, output latched edge N+1)
    task test_4bit(input [3:0] ta, input [3:0] tb, input tc0);
        reg [4:0] exp;
        begin
            @(negedge clk);
            a4   = ta;
            b4   = tb;
            c0_4 = tc0;
            exp  = ta + tb + tc0;
            @(posedge clk); // input regs capture
            @(posedge clk); // output regs capture
            #1;
            if ({c4_out, s4} !== exp) begin
                $display("FAIL [4-bit] A=%h B=%h C0=%b | Got C4=%b S=%h | Exp=%h",
                         ta, tb, tc0, c4_out, s4, exp);
                err_4bit = err_4bit + 1;
            end else begin
                $display("PASS [4-bit] A=%h B=%h C0=%b -> C4=%b S=%h",
                         ta, tb, tc0, c4_out, s4);
            end
        end
    endtask

    // Task: test 8-bit SIMD adder in either mode
    task test_8bit(input [7:0] ta, input [7:0] tb, input tc0, input tmode);
        reg [8:0] exp8;
        reg [4:0] exp_lo, exp_hi;
        begin
            @(negedge clk);
            a8        = ta;
            b8        = tb;
            c0_8      = tc0;
            simd_mode = tmode;
            @(posedge clk); // input regs capture
            @(posedge clk); // output regs capture
            #1;
            if (tmode == 1'b0) begin
                exp8 = ta + tb + tc0;
                if ({c8_out, s8} !== exp8) begin
                    $display("FAIL [SIMD=0] A=%h B=%h C0=%b | Got C8=%b S=%h | Exp=%h",
                             ta, tb, tc0, c8_out, s8, exp8);
                    err_8bit = err_8bit + 1;
                end else begin
                    $display("PASS [SIMD=0] A=%h B=%h C0=%b -> C8=%b S=%h (c4_0=%b)",
                             ta, tb, tc0, c8_out, s8, c4_0_out);
                end
            end else begin
                exp_lo = ta[3:0] + tb[3:0] + tc0;
                exp_hi = ta[7:4] + tb[7:4]; // cin1 forced to 0
                if ({c4_0_out, s8[3:0]} !== exp_lo || {c8_out, s8[7:4]} !== exp_hi) begin
                    $display("FAIL [SIMD=1] A=%h B=%h C0=%b | Got lo=%b_%h hi=%b_%h | Exp lo=%h hi=%h",
                             ta, tb, tc0, c4_0_out, s8[3:0], c8_out, s8[7:4], exp_lo, exp_hi);
                    err_simd1 = err_simd1 + 1;
                end else begin
                    $display("PASS [SIMD=1] A=%h B=%h C0=%b -> lo(C4=%b,S=%h) hi(C8=%b,S=%h)",
                             ta, tb, tc0, c4_0_out, s8[3:0], c8_out, s8[7:4]);
                end
            end
        end
    endtask

    initial begin
        $dumpfile("part3.vcd");
        $dumpvars(0, tb_part3);

        // Initialize and reset
        rst = 1'b1;
        a4 = 4'h0; b4 = 4'h0; c0_4 = 1'b0;
        a8 = 8'h00; b8 = 8'h00; c0_8 = 1'b0; simd_mode = 1'b0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst = 1'b0;

        $display("\n================ 1. 4-bit CLA Verification ================");
        test_4bit(4'h0, 4'h0, 1'b0); // Zeroes
        test_4bit(4'h5, 4'h3, 1'b0); // Normal no carry
        test_4bit(4'h7, 4'h8, 1'b1); // Overflow with C0=1
        test_4bit(4'hF, 4'h0, 1'b1); // Worst-case carry ripple (0->1)
        test_4bit(4'hF, 4'h0, 1'b0); // Worst-case carry ripple (1->0)
        test_4bit(4'hF, 4'hF, 1'b1); // Max + Max + 1
        test_4bit(4'hA, 4'h5, 1'b1); // Alternating bits ripple

        $display("\n================ 2. 8-bit SIMD Mode 0 (8-bit Mode) ================");
        test_8bit(8'h00, 8'h00, 1'b0, 1'b0); // Zeroes
        test_8bit(8'h12, 8'h34, 1'b0, 1'b0); // Normal addition
        test_8bit(8'h0F, 8'h01, 1'b0, 1'b0); // Inter-nibble carry (0x0F + 0x01 = 0x10)
        test_8bit(8'hFF, 8'h00, 1'b1, 1'b0); // Worst-case 8-bit ripple (c0=1 -> S=00, C8=1)
        test_8bit(8'hFF, 8'h00, 1'b0, 1'b0); // Worst-case 8-bit ripple (c0=0 -> S=FF, C8=0)
        test_8bit(8'hFF, 8'hFF, 1'b1, 1'b0); // Max + Max + 1 -> S=FF, C8=1
        test_8bit(8'hA5, 8'h5A, 1'b1, 1'b0); // Alternating bits full ripple

        $display("\n================ 3. 8-bit SIMD Mode 1 (Dual 4-bit Mode) ================");
        test_8bit(8'hFF, 8'h00, 1'b1, 1'b1); // Carry-isolation: lo overflows (c4_0=1), hi stays F (c8=0)
        test_8bit(8'h0F, 8'h01, 1'b0, 1'b1); // Carry-isolation: lo=0 (c4_0=1), hi=0 (c8=0)
        test_8bit(8'hF0, 8'h10, 1'b0, 1'b1); // Independent upper nibble overflow: lo=0, hi=0 (c8=1)
        test_8bit(8'hFF, 8'hFF, 1'b1, 1'b1); // Dual overflow: lo=F (c4_0=1), hi=E (c8=1, cin1=0!)
        test_8bit(8'h59, 8'h48, 1'b0, 1'b1); // Independent INT4: lo 9+8=1 (c4_0=1), hi 5+4=9 (c8=0)

        $display("\n================ Part-III RTL Summary ================");
        $display("4-bit errors      : %0d", err_4bit);
        $display("8-bit SIMD=0 errs : %0d", err_8bit);
        $display("8-bit SIMD=1 errs : %0d", err_simd1);
        $finish;
    end
endmodule