module shift_reg (din,clk,clr,sft,dout);
    input din,clk,clr,sft;
    output reg[8:0] dout;

    always @(posedge clk) begin
        if(clr) dout <= 9'b0;
        else if(sft) dout <= {dout[7:0],din};
    end
    
endmodule