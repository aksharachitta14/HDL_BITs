module top_module (
    input  [31:0] a,
    input  [31:0] b,
    input         sub,
    output [31:0] sum
);

    wire [15:0] b_low, b_high;
    wire [15:0] sum_low, sum_high;
    wire carry;

    // XOR b with sub → invert b when subtracting
    assign b_low  = b[15:0]  ^ {16{sub}};
    assign b_high = b[31:16] ^ {16{sub}};

    // Lower 16-bit adder
    add16 low_add (
        .a(a[15:0]),
        .b(b_low),
        .cin(sub),       // cin = sub
        .sum(sum_low),
        .cout(carry)
    );

    // Upper 16-bit adder
    add16 high_add (
        .a(a[31:16]),
        .b(b_high),
        .cin(carry),     // carry from lower block
        .sum(sum_high),
        .cout()
    );

    // Final 32-bit result
    assign sum = {sum_high, sum_low};

endmodule

