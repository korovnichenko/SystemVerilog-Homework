//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

// A non-parameterized module
// that implements the signed multiplication of 4-bit numbers
// which produces 8-bit result

module signed_mul_4
(
  input  signed [3:0] a, b,
  output signed [7:0] res
);

  assign res = a * b;

endmodule

// A parameterized module
// that implements the unsigned multiplication of N-bit numbers
// which produces 2N-bit result

module unsigned_mul
# (
  parameter n = 8
)
(
  input  [    n - 1:0] a, b,
  output [2 * n - 1:0] res
);

  assign res = a * b;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

// Task:
//
// Implement a parameterized module
// that produces either signed or unsigned result
// of the multiplication depending on the 'signed_mul' input bit.

module signed_or_unsigned_mul
# (
  parameter n = 8
)
(
  input  [    n - 1:0] a, b,
  input                signed_mul,
  output [2 * n - 1:0] res
);
logic sa, sb, sm;
assign sa = a[n - 1];
assign sb = b[n - 1];
logic [n : 0] abs_a, abs_b;
logic [2 * n : 0] res_abs;
assign abs_a = sa ? ({1'b0, ~a} + 1'd1) : ({1'b0,a});
assign abs_b = sb ? ({1'b0, ~b} + 1'd1) : ({1'b0,b});
assign res_abs = abs_a * abs_b;
assign sm = sa ^ sb;
assign res = signed_mul ? (res_abs == 0 ? 0 
                                          : ( (sm == 1) ? (~(res_abs[2 * n - 1 : 0]) + 1'd1)
                                          : res_abs[2 * n - 1 : 0])) 
                                          : ( a * b );

endmodule
