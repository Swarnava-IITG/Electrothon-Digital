module PIPO (din,clk,clr,ld,dout);
    input [7:0] din;
    input clk,clr,ld;

    output reg [7:0] dout;

    always @(posedge clk) begin
        if(clr) dout <= 8'd0;
        else if(ld) dout <= din;
    end

endmodule