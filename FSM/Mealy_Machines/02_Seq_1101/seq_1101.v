`timescale 1ns / 1ps

module seq_1101 (
    input clk, rst,
    input I,
    output reg detected
);

localparam [1:0] S0 = 2'b00,
                 S1 = 2'b01,
                 S2 = 2'b10,
                 S3 = 2'b11;

reg [1:0] state, next_state;

always @ (posedge clk or posedge rst) begin
    if (rst) begin
        state <= S0;
    end
    else begin
        state <= next_state;
    end
end

always @ (*) begin 
    case (state)
        S0 : next_state = (I) ? S1 : S0;
        S1 : next_state = (I) ? S2 : S0;
        S2 : next_state = (I) ? S2 : S3;
        S3 : next_state = (I) ? S1 : S0;
        default : next_state = S0;
    endcase
end

always @ (*) begin
    detected = (state == S3 && I == 1'b1);
end
endmodule