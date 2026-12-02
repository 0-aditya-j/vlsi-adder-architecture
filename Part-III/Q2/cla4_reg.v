// Combinational 4-bit Static CMOS ELM Adder Core (exact Part-I gate equations)
module cla4_comb (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       c4n,   // Internal inverted carry-out (for Part-II Option B NOR2 tap)
    output wire       cout
);
    // Bit-level propagate / generate
    wire p0   = a[0] ^ b[0];                  // U_p0  (XOR)
    wire pn1  = ~(a[1] ^ b[1]);               // U_pn1 (XNOR)
    wire pn2  = ~(a[2] ^ b[2]);               // U_pn2 (XNOR)
    wire pn3  = ~(a[3] ^ b[3]);               // U_pn3 (XNOR)
    wire p2   = ~pn2;                         // INV on pn2 (drives U_t)

    wire gn1  = ~(a[1] & b[1]);               // U_gn1 (NAND2)
    wire gn2  = ~(a[2] & b[2]);               // U_gn2 (NAND2)
    wire gn3  = ~(a[3] & b[3]);               // U_gn3 (NAND2)

    // Carry-tree & partial-sum stages
    wire gm0n = ~((a[0] & b[0]) | (cin & (a[0] | b[0]))); // U_gm0n (MAJ_bar = ~c1)
    wire g10  = ~(gn1 & (pn1 | gm0n));                    // U_G10  (OAI21 = c2)
    wire p32  = ~(pn2 | pn3);                             // U_P32  (NOR2 = p2*p3)
    wire g32  = ~(gn3 & (pn3 | gn2));                     // U_G32  (OAI21 = g3 + p3*g2)
    wire t    = ~(g10 & p2);                              // U_t    (NAND2 = ~(p2*c2))
    wire ps3  = pn3 ^ gn2;                                // U_ps3  (XOR = p3 ^ g2)

    // Sum outputs
    assign sum[0] = p0 ^ cin;                 // U_s0 (XOR)
    assign sum[1] = pn1 ^ gm0n;               // U_s1 (XOR on ~p1, ~c1)
    assign sum[2] = ~(pn2 ^ g10);             // U_s2 (XNOR on ~p2, c2)
    assign sum[3] = ~(t ^ ps3);               // U_s3 (XNOR on ~(p2*c2), p3^g2)

    // Carry-out
    assign c4n  = ~(g32 | (p32 & g10));       // U_c4n (AOI21 = ~c4)
    assign cout = ~c4n;                       // U_c4  (INV)
endmodule

// Part-I: Registered 4-bit ELM Adder
module cla4_reg (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       c0,
    output reg  [3:0] s,
    output reg        c4
);
    reg  [3:0] a_reg, b_reg;
    reg        c0_reg;
    wire [3:0] s_comb;
    wire       c4n_unused, c4_comb;

    always @(posedge clk) begin
        if (rst) begin
            a_reg  <= 4'b0;
            b_reg  <= 4'b0;
            c0_reg <= 1'b0;
        end else begin
            a_reg  <= a;
            b_reg  <= b;
            c0_reg <= c0;
        end
    end

    cla4_comb u_cla4 (
        .a    (a_reg),
        .b    (b_reg),
        .cin  (c0_reg),
        .sum  (s_comb),
        .c4n  (c4n_unused),
        .cout (c4_comb)
    );

    always @(posedge clk) begin
        if (rst) begin
            s  <= 4'b0;
            c4 <= 1'b0;
        end else begin
            s  <= s_comb;
            c4 <= c4_comb;
        end
    end
endmodule