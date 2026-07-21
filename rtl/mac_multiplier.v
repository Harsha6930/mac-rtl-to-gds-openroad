module mac_multiplier(
    input [31:0]a,b,
    output [63:0]p
);

assign p=a*b;
endmodule