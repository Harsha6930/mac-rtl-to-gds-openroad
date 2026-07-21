`timescale 1ns/1ps

module mac_tb();

reg clk,rst,en;
reg [31:0]a,b;
wire [63:0]result;

mac_top MC(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a(a),
    .b(b),
    .result(result)
);

always #5 clk=~clk;

initial
begin

    $dumpfile("sim/output.vcd");
    $dumpvars(0,mac_tb);

    clk=0;
    rst=1;
    en=0;
    a=0;
    b=0;

    #10;

    rst=0;
    en=1;


    // transaction 1
    @(negedge clk);
    a=5;
    b=4;


    // transaction 2
    @(negedge clk);
    a=3;
    b=2;


    // transaction 3
    @(negedge clk);
    a=10;
    b=2;


    @(negedge clk);
    en=0;


    #20;

    $finish;

end
initial
begin
    $monitor("Time=%0t | A=%d | B=%d | Result=%d",$time,a,b,result);
end

endmodule