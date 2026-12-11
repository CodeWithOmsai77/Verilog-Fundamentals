`timescale 1ns / 1ps

module tb_seq_101;

reg  clk;
reg  rst;
reg  I;
wire detected;

integer i;

seq_101 dut (
        .clk(clk),
        .rst(rst),
        .I(I),
        .detected(detected)
    );

always #5 clk = ~clk;

task drive_bit;
    input bit_in;
    begin
        @(negedge clk);
        I = bit_in;
        @(posedge clk);
        #1;
        $display ("Time=%0t | I=%b | state=%0d | next_state=%0d | detected=%b", $time, I, dut.state, dut.next_state, detected);
    end
endtask

initial begin 
    $dumpfile("seq_101.vcd");
    $dumpvars(0, tb_seq_101);

    clk = 1'b0;
    rst = 1'b1;
    I = 1'b0;

    #15;

    rst = 1'b0;

    for ( i = 0 ; i < 20 ; i = i + 1) begin
        drive_bit($random %2);
    end

    #20;

    $finish;

end
endmodule
