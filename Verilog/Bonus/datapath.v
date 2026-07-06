module datapath (din,sft,clr_reg,ld,cnt,result,count_zero,parity_check,clk,done,frame_err,clrA,ldA,clrB,ldB,cmd);
    input din,sft,clr_reg,ld,cnt,clk,done,frame_err,clrA,ldA,clrB,ldB;
    output [7:0] result;
    output count_zero,parity_check;
    output [1:0] cmd;

    wire[10:0] reg_out;
    wire[3:0] count;
    wire[7:0] A,B,A_PLUS_B,data;

    reg[7:0] result_intermidiate;

    assign data = reg_out[8:1];
    assign parity_check = ^reg_out[10:0];
    assign result = (!parity_check && done && !frame_err) ? result_intermidiate : 8'd0;
    assign count_zero = ~|count;
    assign cmd = reg_out[10:9];

    shift_reg data_parity(din,clk,clr_reg,sft,reg_out);
    counter bit_count(ld,clk,cnt,count);
    
    PIPO A_reg(data,clk,clrA,ldA,A);
    PIPO B_reg(data,clk,clrB,ldB,B);
    ADDER ADD(A,B,A_PLUS_B);

    always @(*) begin
        case (cmd)
            2'b00: result_intermidiate = A;
            2'b01: result_intermidiate = B;
            2'b10: result_intermidiate = A_PLUS_B;
            2'b11: result_intermidiate = 8'd0;
            default: result_intermidiate = 8'd0;
        endcase
    end
    
    
endmodule