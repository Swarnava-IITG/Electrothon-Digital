module counter (ld,clk,cnt,count);
    input ld,clk,cnt;
    output reg[3:0] count;

    always @(posedge clk) begin
        if(ld) count <= 4'b1010;
        else if(cnt) count <= count-1;
    end
    
endmodule
