module mac_top(
    input clk,
    input rst,
    input en,

    input [31:0] a,b,

    output [63:0] result
);

wire [63:0] product;
wire [63:0] pipeline_out;

reg [63:0] accumulator;
reg valid_pipe;


mac_multiplier mult(
    .a(a),
    .b(b),
    .p(product)
);


pipeline_register pipe(
    .clk(clk),
    .rst(rst),
    .en(en),
    .d(product),
    .q(pipeline_out)
);


// Delay enable along with data
always @(posedge clk or posedge rst)
begin
    if(rst)
        valid_pipe <= 1'b0;
    else
        valid_pipe <= en;
end


// Accumulator
always @(posedge clk or posedge rst)
begin
    if(rst)
        accumulator <= 64'd0;

    else if(valid_pipe)
        accumulator <= accumulator + pipeline_out;
end


assign result = accumulator;


endmodule