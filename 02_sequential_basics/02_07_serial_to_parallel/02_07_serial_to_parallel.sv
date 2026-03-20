//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module serial_to_parallel
# (
    parameter width = 8
)
(
    input                      clk,
    input                      rst,

    input                      serial_valid,
    input                      serial_data,

    output logic               parallel_valid,
    output logic [width - 1:0] parallel_data
);
    // Task:
    // Implement a module that converts single-bit serial data to the multi-bit parallel value.
    //
    // The module should accept one-bit values with valid interface in a serial manner.
    // After accumulating 'width' bits and receiving last 'serial_valid' input,
    // the module should assert the 'parallel_valid' at the same clock cycle
    // and output 'parallel_data' value.
    //
    // Note:
    // Check the waveform diagram in the README for better understanding.
    logic [$clog2(width-1) - 1 : 0]  counter;


    always_ff @ (posedge clk) begin
        if (parallel_valid)begin
  
            parallel_valid <= '0;

        end

        if (rst) begin

            parallel_data   <= '0;
            parallel_valid  <= '0;
            counter         <= '0;

        end

        else if (~(counter == width - 1'b1) & serial_valid) begin

            parallel_data[counter] <= serial_data;
            counter <= counter + 1'b1; 

        end

        else if ((counter == width - 1'b1) & serial_valid) begin

            parallel_data[counter] <= serial_data;
            counter <= counter + 1'b1;
            parallel_valid <= 1'b1;

        end
    end

endmodule
