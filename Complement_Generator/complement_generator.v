module complement_generator (
    input  [3:0] data_in,
    output [3:0] ones_comp,
    output [3:0] twos_comp
);
    assign ones_comp = ~data_in;
    assign twos_comp = ~data_in + 1'b1;
endmodule
