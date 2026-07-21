module pipeline_register(
    input clk,rst,en,
    input [63:0]d,
    output reg [63:0]q
);

always @(posedge clk or posedge rst)
begin
    if(rst)
        q<=64'd0;
    else if(en)
        q<=d;
end

endmodule