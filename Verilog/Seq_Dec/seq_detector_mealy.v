module seq_detector_mealy (x,rst,clk,z);
    input x,clk,rst;
    output reg z;

    parameter s0 = 2'b00,s1 = 2'b01,s2 = 2'b10,s3 = 2'b11;
    reg[1:0] state,next_state;

    always @(posedge clk) begin
        if(rst) state <= s0;
        else state <= next_state;
    end

    always @(*) begin
        case (state)
            s0: next_state = x?s1:s0;
            s1: next_state = x?s1:s2;
            s2: next_state = x?s3:s0;
            s3: next_state = x?s1:s2;
            default: next_state = s0;
        endcase
    end

    always @(*) begin
        case (state)
            s0: z = x? 1'b0 : 1'b0;
            s1: z = x? 1'b0 : 1'b0;
            s2: z = x? 1'b1 : 1'b0;
            s3: z = x? 1'b1 : 1'b1;
            default: z = 0;
        endcase
    end
endmodule