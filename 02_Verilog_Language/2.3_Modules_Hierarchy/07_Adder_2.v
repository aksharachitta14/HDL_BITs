module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);//
     wire [15:0]w1;
    wire [15:0]w2;
    wire w3;
    add16 add1(.a(a[15:0]),.b(b[15:0]),.sum(w1),.cout(w3));
    add16 add2(.a(a[31:16]),.b(b[31:16]),.sum(w2),.cin(w3));
    assign sum={w2,w1};

endmodule

module add1 ( input a, input b, input cin,   output sum, output cout );

// Full adder module here
    assign {cout,sum}=a+b+cin;

endmodule

