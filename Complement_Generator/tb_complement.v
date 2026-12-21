module tb_complement;
    reg  [3:0] data_in;
    wire [3:0] ones_comp;
    wire [3:0] twos_comp;

    // Instantiate the Unit Under Test (UUT)
    complement_generator uut (
        .data_in(data_in),
        .ones_comp(ones_comp),
        .twos_comp(twos_comp)
    );

    initial begin

        $dumpfile("complement.vcd");
        $dumpvars(0, tb_complement);
        
        $monitor("Time=%0t | Input=%b (%0d) | 1's Comp=%b | 2's Comp=%b", 
                 $time, data_in, data_in, ones_comp, twos_comp);

        data_in = 4'b0000; #10; // 0
        data_in = 4'b0101; #10; // 5
        data_in = 4'b1010; #10; // 10
        data_in = 4'b1111; #10; // 15
        
        $finish;
    end
endmodule
