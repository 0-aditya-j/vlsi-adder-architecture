// Part-II: Registered 8-bit SIMD-Reconfigurable ELM Adder (Option B: direct c4n tap)
module simd_cla8_reg (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       c0,
    input  wire       simd_mode,
    output reg  [7:0] s,
    output reg        c4_0,
    output reg        c8
);
    reg  [7:0] a_reg, b_reg;
    reg        c0_reg;
    wire [3:0] s_lo_comb, s_hi_comb;
    wire       c4n_0, c4_0_comb;
    wire       c8n_unused, c8_comb;
    wire       cin1;

    // Input registers (17 primary inputs)
    always @(posedge clk) begin
        if (rst) begin
            a_reg  <= 8'b0;
            b_reg  <= 8'b0;
            c0_reg <= 1'b0;
        end else begin
            a_reg  <= a;
            b_reg  <= b;
            c0_reg <= c0;
        end
    end

    // Lower 4-bit ELM core (CLA0)
    cla4_comb u_cla0 (
        .a    (a_reg[3:0]),
        .b    (b_reg[3:0]),
        .cin  (c0_reg),
        .sum  (s_lo_comb),
        .c4n  (c4n_0),
        .cout (c4_0_comb)
    );

    // Carry-gating cell (U_gate: NOR2_k1 on simd_mode and CLA0/c4n)
    assign cin1 = ~(simd_mode | c4n_0);

    // Upper 4-bit ELM core (CLA1)
    cla4_comb u_cla1 (
        .a    (a_reg[7:4]),
        .b    (b_reg[7:4]),
        .cin  (cin1),
        .sum  (s_hi_comb),
        .c4n  (c8n_unused),
        .cout (c8_comb)
    );

    // Output registers (10 primary outputs)
    always @(posedge clk) begin
        if (rst) begin
            s    <= 8'b0;
            c4_0 <= 1'b0;
            c8   <= 1'b0;
        end else begin
            s    <= {s_hi_comb, s_lo_comb};
            c4_0 <= c4_0_comb;
            c8   <= c8_comb;
        end
    end
endmodule