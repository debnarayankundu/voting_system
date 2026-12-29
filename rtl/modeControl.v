`timescale 1ns / 1ps

module modeControl(
    input clock,
    input reset,
    input mode,
    input valid_vote_casted,

    input [7:0] candidate1_vote,
    input [7:0] candidate2_vote,
    input [7:0] candidate3_vote,
    input [7:0] candidate4_vote,

    input candidate1_button_press,
    input candidate2_button_press,
    input candidate3_button_press,
    input candidate4_button_press,

    output reg [7:0] leds
);

reg [30:0] counter;

always @(posedge clock)
begin
    if(reset)
        counter <= 0;

    else if(valid_vote_casted)
        counter <= 100000000;

    else if(counter > 0)
        counter <= counter - 1;

    else
        counter <= 0;
end


always @(posedge clock)
begin
    if(reset)
        leds <= 8'h00;

    else
    begin
        // VOTING MODE
        if(mode == 0)
        begin
            if(counter > 0 || valid_vote_casted)
                leds <= 8'hFF;
            else
                leds <= 8'h00;
        end

        // RESULT DISPLAY MODE
        else
        begin
            if(candidate1_button_press)
                leds <= candidate1_vote;

            else if(candidate2_button_press)
                leds <= candidate2_vote;

            else if(candidate3_button_press)
                leds <= candidate3_vote;

            else if(candidate4_button_press)
                leds <= candidate4_vote;

            else
                leds <= 8'h00;
        end
    end
end

endmodule
