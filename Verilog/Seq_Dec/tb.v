module tb;
    reg clk,x,rst;
    wire z;

    seq_detector_moore DUT(x,rst,clk,z);

    initial begin
        clk=1'b0;
        rst=1'b1;
        #7 rst = 1'b0;
    end

    always #5 clk = ~clk;

    initial begin
        #12 x=0;#10 x=1;#10 x=0;#10 x=1;
        #10 x=0;#10 x=0;#10 x=1;#10 x=1;
        #10 x=0;#10 x=1;#10 x=0;#10 x=1;
        #10 x=0;
    end

    initial begin
        $dumpfile("seq.vcd");
        $dumpvars(0,tb);

        #140 $finish;
    end

    initial begin
        #17 $display("%d",z);
        repeat(12) begin
            #10 $display("%d",z);
        end
    end
endmodule