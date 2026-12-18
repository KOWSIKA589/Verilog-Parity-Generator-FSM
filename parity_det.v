module parity_gen(x, clk, z);

input x, clk;
output reg z;

reg even_odd;       // The machine state

parameter EVEN = 0, ODD = 1;

always @(posedge clk)
    case (even_odd)

        EVEN: even_odd <= x ? ODD : EVEN;

        ODD:  even_odd <= x ? EVEN : ODD;

        default: even_odd <= EVEN;

    endcase

always @(even_odd)
    case (even_odd)

        EVEN: z = 0;
        ODD:  z = 1;

    endcase

endmodule

module test_parity;

reg clk, x;
wire z;

parity_gen PAR (x, clk, z);

initial
begin
    $dumpfile("parity.vcd");
    $dumpvars(0, test_parity);
    clk = 1'b0;
end

always #5 clk = ~clk;

initial
begin
    #2  x = 0;
    #10 x = 1;
    #10 x = 1;
    #10 x = 1;
    #10 x = 0;
    #10 x = 1;
    #10 x = 1;
    #10 x = 1;
    #10 x = 0;
    #10 $finish;
end

endmodule