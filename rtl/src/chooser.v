`timescale 1ns/1ps

module chooser
#(
    parameter HIST_BITS = 4
)
(
    input wire clk,
    input wire rst,
    input wire update,

    input wire [HIST_BITS-1:0] history,

    input wire local_prediction,
    input wire global_prediction,

    input wire actual_outcome,

    output wire prediction
);

reg [1:0] chooser_table [0:(1<<HIST_BITS)-1];

wire [1:0] counter;

integer i;

assign counter = chooser_table[history];

assign prediction =
        counter[1] ?
        global_prediction :
        local_prediction;

always @(posedge clk)
begin

    if(rst)
    begin

        for(i=0;i<(1<<HIST_BITS);i=i+1)
            chooser_table[i] <= 2'b01;

    end

    else if(update)
    begin

        if(local_prediction != global_prediction)
        begin

            if(global_prediction == actual_outcome)
            begin

                case(counter)

                2'b00: chooser_table[history] <= 2'b01;
                2'b01: chooser_table[history] <= 2'b10;
                2'b10: chooser_table[history] <= 2'b11;
                2'b11: chooser_table[history] <= 2'b11;

                endcase

            end

            else
            begin

                case(counter)

                2'b00: chooser_table[history] <= 2'b00;
                2'b01: chooser_table[history] <= 2'b00;
                2'b10: chooser_table[history] <= 2'b01;
                2'b11: chooser_table[history] <= 2'b10;

                endcase

            end

        end

    end

end

endmodule