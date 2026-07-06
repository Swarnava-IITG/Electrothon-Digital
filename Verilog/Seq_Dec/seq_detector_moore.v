module seq_detector_moore (x,rst,clk,z);
    input x,clk,rst;
    output reg z;

    parameter s0 = 3'b000,s1 = 3'b001,s2 = 3'b010,s3 = 3'b011,s4 = 3'b100,s5 = 3'b101;
    reg[2:0] state,next_state;

    always @(posedge clk) begin
        if(rst) state <= s0;
        else state <= next_state;
    end

    always @(*) begin
        case (state)
            s0: next_state = x?s1:s0;
            s1: next_state = x?s1:s2;
            s2: next_state = x?s3:s0;
            s3: next_state = x?s5:s4;
            s4: next_state = x?s3:s0;
            s5: next_state = x?s1:s2;
            default: next_state = s0;
        endcase
    end

    always @(*) begin
        case (state)
            s0: z = 1'b0;
            s1: z = 1'b0;
            s2: z = 1'b0;
            s3: z = 1'b1;
            s4: z = 1'b1;
            s5: z = 1'b1;
            default: z = 0;
        endcase
    end
endmodule