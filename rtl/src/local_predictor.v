`timescale 1ns / 1ps

module local_predictor #(
    parameter PC_BITS   = 4,
    parameter HIST_BITS = 4
)(
    input  wire                     clk,
    input  wire                     rst,
    input  wire                     update,
    input  wire [PC_BITS-1:0]       pc,
    input  wire                     actual_outcome,

    output wire                     prediction
);

    //==========================================================
    // Local History Table (LHT)
    // Stores recent history for each branch (indexed by PC)
    //==========================================================

    reg [HIST_BITS-1:0] local_history_table [0:(1<<PC_BITS)-1];

    //==========================================================
    // Local Pattern History Table (PHT)
    // Each entry is a 2-bit saturating counter
    //==========================================================

    reg [1:0] local_pattern_table [0:(1<<HIST_BITS)-1];

    //==========================================================
    // Internal Signals
    //==========================================================

    wire [HIST_BITS-1:0] history;
    wire [1:0] counter;

    integer i;

    assign history    = local_history_table[pc];
    assign counter    = local_pattern_table[history];

    // MSB of counter gives prediction
    assign prediction = counter[1];

    //==========================================================
    // Sequential Logic
    //==========================================================

    always @(posedge clk) begin

        if (rst) begin

            // Initialize Local History Table
            for(i = 0; i < (1<<PC_BITS); i = i + 1)
                local_history_table[i] <= {HIST_BITS{1'b0}};

            // Initialize Pattern History Table
            // Weakly Not Taken = 2'b01
            for(i = 0; i < (1<<HIST_BITS); i = i + 1)
                local_pattern_table[i] <= 2'b01;

        end

        else if(update) begin

            //--------------------------------------------------
            // Update Saturating Counter
            //--------------------------------------------------

            case(counter)

                // Strongly Not Taken
                2'b00:
                begin
                    if(actual_outcome)
                        local_pattern_table[history] <= 2'b01;
                end

                // Weakly Not Taken
                2'b01:
                begin
                    if(actual_outcome)
                        local_pattern_table[history] <= 2'b10;
                    else
                        local_pattern_table[history] <= 2'b00;
                end

                // Weakly Taken
                2'b10:
                begin
                    if(actual_outcome)
                        local_pattern_table[history] <= 2'b11;
                    else
                        local_pattern_table[history] <= 2'b01;
                end

                // Strongly Taken
                2'b11:
                begin
                    if(!actual_outcome)
                        local_pattern_table[history] <= 2'b10;
                end

            endcase

            //--------------------------------------------------
            // Update Local History Register
            //--------------------------------------------------

            local_history_table[pc] <=
            {
                history[HIST_BITS-2:0],
                actual_outcome
            };

        end

    end

endmodule