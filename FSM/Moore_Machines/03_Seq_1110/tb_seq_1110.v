
`timescale 1ns / 1ps

module tb_seq_1110;

reg clk;
reg rst;
reg I;
wire detected;

reg [3:0] history;
reg expected;
integer i;
integer errors;

seq_1110 dut (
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

        history = {history[2:0], I};
        expected = (history == 4'b1110);

        if (detected !== expected) begin
            $display("FAIL | Time=%0t | History=%b | Expected=%b | Actual=%b",
                     $time, history, expected, detected);
            errors = errors + 1;
        end
        else if (detected == 1'b1) begin
            $display("*** SEQUENCE DETECTED 1110 | History=%b | Time=%0t ***",history, $time);
        end
        else begin
            $display("PASS | Time=%0t | History=%b | Detected=%b", $time, history, detected);
        end
    end
endtask

initial begin

    $dumpfile("seq_1110.vcd");
    $dumpvars(0, tb_seq_1110);

    clk = 1'b0;
    rst = 1'b1;
    I = 1'b0;

    history = 4'b0000;
    expected = 1'b0;
    errors = 0;

    repeat (2) @(negedge clk);
    rst = 1'b0;

    // Basic detection
    drive_bit(1'b1);
    drive_bit(1'b1);
    drive_bit(1'b1);
    drive_bit(1'b0);

    // Overlapping detection: 1101101
    drive_bit(1'b1);
    drive_bit(1'b1);
    drive_bit(1'b1);
    drive_bit(1'b0);
    drive_bit(1'b1);

    // Random testing
    for (i = 0; i < 8; i = i + 1)
        drive_bit($random & 1);

    #10;

    if (errors == 0)
        $display("\nALL TESTS PASSED");
    else
        $display("\nTEST FAILED | Total errors = %0d", errors);

    $finish;
end

endmodule
