module shift_reg (din,clk,clr,sft,dout);
    input din,clk,clr,sft;
    output reg[10:0] dout;

    always @(posedge clk) begin
        if(clr) dout <= 11'd0;
        else if(sft) dout <= {dout[9:0],din};
    end
    
endmodule