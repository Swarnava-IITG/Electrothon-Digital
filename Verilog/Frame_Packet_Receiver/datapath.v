module datapath (din,sft,clr_reg,ld,cnt,dout,count_zero,parity_check,clk,done,frame_err);
    input din,sft,clr_reg,ld,cnt,clk,done,frame_err;
    output [7:0] dout;
    output count_zero,parity_check;

    wire[8:0] reg_out;
    wire[3:0] count;

    assign parity_check = ^reg_out;
    assign dout = (!parity_check && done && !frame_err) ? reg_out[8:1] : 8'd0;
    assign count_zero = ~|count;

    shift_reg data_parity(din,clk,clr_reg,sft,reg_out);
    counter bit_count(ld,clk,cnt,count);
    
endmodule