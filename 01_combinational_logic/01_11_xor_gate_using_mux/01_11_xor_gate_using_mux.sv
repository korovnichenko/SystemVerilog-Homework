//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module mux
(
  input  d0, d1,
  input  sel,
  output y
);

  assign y = sel ? d1 : d0;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module xor_gate_using_mux
(
    input  a,
    input  b,
    output o
);

  // Task:
  // Implement xor gate using instance(s) of mux,
  // constants 0 and 1, and wire connections
  wire my_and, my_or, my_nand, my_xor;

  mux and_gate(.d0(1'b0), .d1(a), .sel(b), .y(my_and));                // a and b

  mux nand_gate(.d0(1'b1), .d1(1'b0), .sel(my_and), .y(my_nand));   // not (a and b)

  mux or_gate(.d0(a), .d1(1), .sel(b), .y(my_or));                  // a or b

  mux xor_gate(.d0(1'b0), .d1(my_nand), .sel(my_or), .y(my_xor));       // a xor b
  assign o = my_xor;

endmodule
