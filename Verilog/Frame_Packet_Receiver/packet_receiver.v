module packet_receiver (x,rst,clk,data_out,done,parity_err,frame_err);
    input x,rst,clk;
    output [7:0] data_out;
    output done,parity_err,frame_err;

    wire sft,clr_reg,ld,cnt,count_zero,parity_check;


    datapath DATA(x,sft,clr_reg,ld,cnt,data_out,count_zero,parity_check,clk,done,frame_err);
    controller CONN(rst,x,clk,count_zero,parity_check,done,parity_err,frame_err,sft,clr_reg,ld,cnt);
    
endmodule