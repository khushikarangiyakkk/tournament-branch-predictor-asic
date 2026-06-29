`timescale 1ns / 1ps

module global_predictor #(
    parameter HIST_BITS = 4
)(
    input  wire                 clk,
    input  wire                 rst,
    input  wire                 update,
    input  wire                 actual_outcome,

    output wire                 prediction,
    output wire [HIST_BITS-1:0] global_history_out
);

    //=========================================================
    // Global History Register (GHR)
    //=========================================================

    reg [HIST_BITS-1:0] global_history;

    //=========================================================
    // Pattern History Table (PHT)
    //=========================================================

    reg [1:0] global_pattern_table [0:(1<<HIST_BITS)-1];

    //=========================================================
    // Internal Signals
    //=========================================================

    wire [1:0] counter;

    integer i;

    assign counter = global_pattern_table[global_history];

    // MSB decides prediction
    assign prediction = counter[1];
    assign global_history_out = global_history;

    //=========================================================
    // Sequential Logic
    //=========================================================

    always @(posedge clk) begin

        if (rst) begin

            global_history <= {HIST_BITS{1'b0}};

            for(i = 0; i < (1<<HIST_BITS); i = i + 1)
                global_pattern_table[i] <= 2'b01;

        end

        else if(update) begin

            //---------------------------------------------
            // Update Saturating Counter
            //---------------------------------------------

            case(counter)

                2'b00:
                begin
                    if(actual_outcome)
                        global_pattern_table[global_history] <= 2'b01;
                end

                2'b01:
                begin
                    if(actual_outcome)
                        global_pattern_table[global_history] <= 2'b10;
                    else
                        global_pattern_table[global_history] <= 2'b00;
                end

                2'b10:
                begin
                    if(actual_outcome)
                        global_pattern_table[global_history] <= 2'b11;
                    else
                        global_pattern_table[global_history] <= 2'b01;
                end

                2'b11:
                begin
                    if(!actual_outcome)
                        global_pattern_table[global_history] <= 2'b10;
                end

            endcase

            //---------------------------------------------
            // Update Global History Register
            //---------------------------------------------

            global_history <=
            {
                global_history[HIST_BITS-2:0],
                actual_outcome
            };

        end

    end

endmodule