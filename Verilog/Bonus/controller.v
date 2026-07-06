module controller (rst,x,clk,count_zero,parity_check,done,parity_err,frame_err,sft,clr_reg,ld,cnt,clrA,ldA,clrB,ldB,cmd);
    input x,clk,rst,count_zero,parity_check;
    input [1:0] cmd;

    output reg done,parity_err,frame_err,sft,clr_reg,ld,cnt,clrA,ldA,clrB,ldB;

    reg [1:0] state,next_state;
    parameter s0 = 2'b00,s1 = 2'b01,s2 = 2'b10,s3 = 2'b11;

    always @(posedge clk) begin
        if(rst) state <= s0;
        else state <= next_state;
    end

    always @(*) begin
        case (state)
            s0: next_state = x?s0:s1;
            s1: next_state = count_zero? s2:s1;
            s2: next_state = s3;
            s3: next_state = s0;
            default: next_state = s0;
        endcase
    end

    always @(*) begin
        clr_reg=0;ld=0;sft=0;cnt=0;done=0;parity_err=0;frame_err=0;clrA=0;clrB=0;ldA=0;ldB=0;
        case (state)
            s0: begin clr_reg=1; ld=1; end
            s1: begin sft=1; cnt=1; end

            s2: begin
                ldA = (x && !parity_check && cmd == 2'b00)?1:0;
                ldB = (x && !parity_check && cmd == 2'b01)?1:0;
                clrA = (x && !parity_check && cmd == 2'b11)?1:0;
                clrB = (x && !parity_check && cmd == 2'b11)?1:0;
                end

            s3: begin done=1; parity_err=parity_check; frame_err=x?0:1; end
            default: begin clr_reg=0;ld=0;sft=0;cnt=0;done=0;parity_err=0;frame_err=0;clrA=0;clrB=0;ldA=0;ldB=0; end
        endcase
    end
    
endmodule
