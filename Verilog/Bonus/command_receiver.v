module command_receiver (x,rst,clk,result,done,parity_err,frame_err);
    input x,rst,clk;
    output [7:0] result;
    output done,parity_err,frame_err;

    wire sft,clr_reg,ld,cnt,count_zero,parity_check,ldA,ldB,clrA,clrB;
    wire [1:0] cmd;


    datapath DATA(x,sft,clr_reg,ld,cnt,result,count_zero,parity_check,clk,done,frame_err,clrA,ldA,clrB,ldB,cmd);
    controller CONN(rst,x,clk,count_zero,parity_check,done,parity_err,frame_err,sft,clr_reg,ld,cnt,clrA,ldA,clrB,ldB,cmd);
    
endmodule