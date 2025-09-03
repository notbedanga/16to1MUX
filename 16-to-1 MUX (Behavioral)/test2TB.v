`timescale 1ns/1ps
module testb2;

    reg [15:0]A; reg[3:0]S; wire F;

    mux16_1 M(.in(A), .sel(S), .out(F));

    initial
        begin
            $dumpfile("test2TB.vcd");
            $dumpvars(0, testb2);
            $monitor($time, "A=%b, S=%b, F=%b", A, S, F);
            #5 A=16'b0011111100001010; S=4'b0000;
            #5 S=4'b0001;
            #5 S=4'b0110;
            #5 S=4'b1100;
            #5 $finish;
        end

endmodule