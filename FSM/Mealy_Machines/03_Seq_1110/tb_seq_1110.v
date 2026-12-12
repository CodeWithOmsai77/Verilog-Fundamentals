
`timescale 1ns / 1ps

module tb_seq_1110;

reg clk;
reg rst;
reg I;
wire detected;

reg [2:0] history;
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

        // Check Mealy output before the active clock edge
        #1;
        expected = ({history, I} == 4'b1110);

        if (detected !== expected) begin
            $display("FAIL | Time=%0t | History=%b | I=%b | Expected=%b | Actual=%b",
                     $time, history, I, expected, detected);
            errors = errors + 1;
        end
        else if (detected == 1'b1) begin
            $display("*** SEQUENCE 1110 DETECTED | Time=%0t | History=%b | Input=%b ***",  $time, history, I);
        end
        else begin
            $display("PASS | Time=%0t | Detected=%b | History=%b | Input=%b", $time, detected, history, I );
        end

        // Allow the FSM to update its state
        @(posedge clk);
        #1;
        history = {history[1:0], I};

    end
endtask

initial begin

    $dumpfile("seq_1110.vcd");
    $dumpvars(0, tb_seq_1110);

    clk = 1'b0;
    rst = 1'b1;
    I = 1'b0;

    history = 3'b000;
    expected = 1'b0;
    errors = 0;

    // Keep reset active for two clock cycles
    repeat (2) @(negedge clk);
    rst = 1'b0;

    // Directed test: detect 1101
    drive_bit(1'b1);
    drive_bit(1'b1);
    drive_bit(1'b1);
    drive_bit(1'b0);

    // Overlapping detection test
    drive_bit(1'b1);
    drive_bit(1'b0);
    drive_bit(1'b1);

    // Random test
    for (i = 0; i < 20; i = i + 1) begin
        drive_bit($random & 1);
    end

    #10;

    if (errors == 0)
        $display("\nALL TESTS PASSED");
    else
        $display("\nTEST FAILED | Total errors = %0d", errors);

    $finish;

end

endmodule