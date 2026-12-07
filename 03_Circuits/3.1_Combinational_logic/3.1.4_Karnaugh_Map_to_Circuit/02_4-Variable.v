module top_module(
    input a,
    input b,
    input c,
    input d,
    output out  ); 
    assign out=(~a&(~d)|(c&b&d)|(a&d&(~b))|(~c&(~b)));
endmodule
