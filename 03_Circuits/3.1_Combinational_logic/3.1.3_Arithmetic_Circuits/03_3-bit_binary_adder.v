module top_module( 
    input [2:0] a, b,
    input cin,
    output reg [2:0] cout,
    output  reg [2:0] sum );
 	integer i;
    assign sum[0]=a[0]^b[0]^cin;
    assign cout[0]=a[0]&b[0] | b[0]&cin | a[0]&cin;
    always @(*)begin
    	for(i=1;i<3;i=i+1)begin
            sum[i]=a[i]^b[i]^cout[i-1];
            cout[i]=a[i]&b[i] | b[i]&cout[i-1] | a[i]&cout[i-1];
    	end
    end
endmodule
