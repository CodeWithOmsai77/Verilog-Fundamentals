`timescale 1ns / 1ps

module tb_design;

// 1. Declare input signals (reg)

// 2. Declare output signals (wire)

// 3. Declare expected output signals (reg)

// 4. Declare counters
integer i;
integer errors;
integer passed;

// 5. Instantiate DUT

initial begin

    // 6. Waveform generation
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_design);

    // 7. Initialize counters
    errors = 0;
    passed = 0;

    // 8. Test case loop
    for (i = 0; i < TOTAL_CASES; i = i + 1) begin

        // A. Apply inputs

        // B. Calculate expected output

        // C. Wait for output
        #10;

        // D. Compare actual and expected
        if (actual !== expected) begin
            errors = errors + 1;
            $display("FAIL");
        end
        else begin
            passed = passed + 1;
            $display("PASS");
        end
    end

    // 9. Print final summary
    $display("Total Cases : %0d", passed + errors);
    $display("Passed      : %0d", passed);
    $display("Failed      : %0d", errors);

    if (errors == 0)
        $display("ALL TEST CASES PASSED");
    else
        $display("TEST FAILED");

    // 10. End simulation
    $finish;

end
endmodule