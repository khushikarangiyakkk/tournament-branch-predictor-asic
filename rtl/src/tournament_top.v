`timescale 1ns / 1ps

module tournament_top(

    input wire clk,
    input wire rst,
    input wire update,

    input wire [3:0] pc,

    input wire actual_outcome,

    output wire prediction

);

wire local_prediction;
wire global_prediction;
wire [3:0] global_history;

//-----------------------------------------------------
// Local Predictor
//-----------------------------------------------------

local_predictor LP(

    .clk(clk),
    .rst(rst),
    .update(update),

    .pc(pc),

    .actual_outcome(actual_outcome),

    .prediction(local_prediction)

);

//-----------------------------------------------------
// Global Predictor
//-----------------------------------------------------

global_predictor GP(

    .clk(clk),
    .rst(rst),
    .update(update),

    .actual_outcome(actual_outcome),

    .prediction(global_prediction),

    .global_history_out(global_history)

);

//-----------------------------------------------------
// Chooser
//-----------------------------------------------------

chooser CH(

    .clk(clk),
    .rst(rst),
    .update(update),

    .history(global_history),

    .local_prediction(local_prediction),

    .global_prediction(global_prediction),

    .actual_outcome(actual_outcome),

    .prediction(prediction)

);

endmodule