module tb;
    reg rst,clk,x;
    wire done,parity_err,frame_err;
    wire [7:0] data_out;

    packet_receiver DUT(x,rst,clk,data_out,done,parity_err,frame_err);

    initial begin
        clk=0;
        x=1;
        rst=1;#7 rst=0;
    end

    always #5 clk = !clk;

    initial begin
        $dumpfile("test.vcd");
        $dumpvars(0,tb);
        $monitor("done=%b data_out=%b parity_err=%b frame_err=%b",done,data_out,parity_err,frame_err);
        #300 $finish;
    end

    initial begin
        #12 x=0; //start
        #10 x=0;#10 x=1;#10 x=1;#10 x=0; //data
        #10 x=1;#10 x=1;#10 x=0;#10 x=1; //data
        #10 x=1; //parity
        #10 x=1; //stop
        
        #20 x=0; //start
        #10 x=0;#10 x=1;#10 x=0;#10 x=1; //data
        #10 x=0;#10 x=1;#10 x=1;#10 x=0; //data
        #10 x=0; //parity
        #10 x=1; //stop
    end

endmodule