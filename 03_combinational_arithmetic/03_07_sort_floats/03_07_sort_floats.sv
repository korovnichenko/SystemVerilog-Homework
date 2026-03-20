//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module sort_two_floats_ab (
    input        [FLEN - 1:0] a,
    input        [FLEN - 1:0] b,

    output logic [FLEN - 1:0] res0,
    output logic [FLEN - 1:0] res1,
    output                    err
);

    logic a_less_or_equal_b;

    f_less_or_equal i_floe (
        .a   ( a                 ),
        .b   ( b                 ),
        .res ( a_less_or_equal_b ),
        .err ( err               )
    );

    always_comb begin : a_b_compare
        if ( a_less_or_equal_b ) begin
            res0 = a;
            res1 = b;
        end
        else
        begin
            res0 = b;
            res1 = a;
        end
    end

endmodule

//----------------------------------------------------------------------------
// Example - different style
//----------------------------------------------------------------------------

module sort_two_floats_array
(
    input        [0:1][FLEN - 1:0] unsorted,
    output logic [0:1][FLEN - 1:0] sorted,
    output                         err
);

    logic u0_less_or_equal_u1;

    f_less_or_equal i_floe
    (
        .a   ( unsorted [0]        ),
        .b   ( unsorted [1]        ),
        .res ( u0_less_or_equal_u1 ),
        .err ( err                 )
    );

    always_comb
        if (u0_less_or_equal_u1)
            sorted = unsorted;
        else
              {   sorted [0],   sorted [1] }
            = { unsorted [1], unsorted [0] };

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module sort_three_floats (
    input        [0:2][FLEN - 1:0] unsorted,
    output logic [0:2][FLEN - 1:0] sorted,
    output                         err
);

    // Task:
    // Implement a module that accepts three Floating-Point numbers and outputs them in the increasing order.
    // The module should be combinational with zero latency.
    // The solution can use up to three instances of the "f_less_or_equal" module.
    //
    // Notes:
    // res0 must be less or equal to the res1
    // res1 must be less or equal to the res2
    //
    // The FLEN parameter is defined in the "import/preprocessed/cvw/config-shared.vh" file
    // and usually equal to the bit width of the double-precision floating-point number, FP64, 64 bits.
    logic le0_1, le1_2, le2_0;
    logic err01, err12, err20;
f_less_or_equal c01
    (
        .a   ( unsorted [0]        ),
        .b   ( unsorted [1]        ),
        .res ( le0_1               ),
        .err ( err10               )
    );
f_less_or_equal c12
    (
        .a   ( unsorted [1]        ),
        .b   ( unsorted [2]        ),
        .res ( le1_2               ),
        .err ( err12               )
    );
f_less_or_equal c20
    (
        .a   ( unsorted [2]        ),
        .b   ( unsorted [0]        ),
        .res ( le2_0               ),
        .err ( err20               )
    );
    assign err = err10 | err12 | err20;
    assign sorted = le0_1 ? 
                            (le1_2 ? 
                                    ( unsorted ) : 
                                    (le2_0 ?
                                             ( {unsorted[1:2], unsorted[0]}):
                                             ( {unsorted[0], unsorted[2], unsorted[1]}) )) : 
                            (le1_2 ? 
                                    (le2_0 ? 
                                             ( {unsorted[2], unsorted[0:1]} ):
                                             ( {unsorted[1], unsorted[0], unsorted[2]} )) : 
                                             (le2_0 ? 
                                                      ( unsorted[2:0]):
                                                      ( unsorted) ));

endmodule
