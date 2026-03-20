//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module add
(
  input  [3:0] a, b,
  output [3:0] sum
);

  assign sum = a + b;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module signed_add_with_saturation
(
  input  [3:0] a, b,
  output [3:0] sum
);

  // Task:
  //
  // Implement a module that adds two signed numbers with saturation.
  //
  // "Adding with saturation" means:
  //
  // When the result does not fit into 4 bits,
  // and the arguments are positive,
  // the sum should be set to the maximum positive number.
  //
  // When the result does not fit into 4 bits,
  // and the arguments are negative,
  // the sum should be set to the minimum negative number.
  logic s, overflow;
  logic s_a, s_b;
  logic [3:0] temp;
  assign temp = a + b;
  assign s_a = a[3];
  assign s_b = b[3];
  assign overflow = (s_a == s_b) ? (temp[3] == s_a ? 0 : 1) : 0;

  assign sum = overflow ? (s_a == 1 ? ( 4'b1000 ) : ( 4'b0111 )) : ( a + b );


endmodule
