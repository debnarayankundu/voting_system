`timescale 1ns / 1ps

module votingmachine(
    input clock,
    input reset,
    input mode,

    input button1,
    input button2,
    input button3,
    input button4,

    output [7:0] led
);


wire valid_vote_1;
wire valid_vote_2;
wire valid_vote_3;
wire valid_vote_4;

wire [7:0] candi1_vote_recvd;
wire [7:0] candi2_vote_recvd;
wire [7:0] candi3_vote_recvd;
wire [7:0] candi4_vote_recvd;


wire any_valid_vote;

assign any_valid_vote = valid_vote_1 |
                        valid_vote_2 |
                        valid_vote_3 |
                        valid_vote_4;



buttoncontrol bc1(
    .clock(clock),
    .button(button1),
    .reset(reset),
    .valid_vote(valid_vote_1)
);


buttoncontrol bc2(
    .clock(clock),
    .button(button2),
    .reset(reset),
    .valid_vote(valid_vote_2)
);


buttoncontrol bc3(
    .clock(clock),
    .button(button3),
    .reset(reset),
    .valid_vote(valid_vote_3)
);


buttoncontrol bc4(
    .clock(clock),
    .button(button4),
    .reset(reset),
    .valid_vote(valid_vote_4)
);



votelogger VL(
    .clock(clock),
    .reset(reset),
    .mode(mode),

    .candidate1_valid_vote(valid_vote_1),
    .candidate2_valid_vote(valid_vote_2),
    .candidate3_valid_vote(valid_vote_3),
    .candidate4_valid_vote(valid_vote_4),

    .candidate1_vote_recvd(candi1_vote_recvd),
    .candidate2_vote_recvd(candi2_vote_recvd),
    .candidate3_vote_recvd(candi3_vote_recvd),
    .candidate4_vote_recvd(candi4_vote_recvd)
);


modeControl MC(
    .clock(clock),
    .reset(reset),
    .mode(mode),

    .valid_vote_casted(any_valid_vote),

    .candidate1_vote(candi1_vote_recvd),
    .candidate2_vote(candi2_vote_recvd),
    .candidate3_vote(candi3_vote_recvd),
    .candidate4_vote(candi4_vote_recvd),

    .candidate1_button_press(button1),
    .candidate2_button_press(button2),
    .candidate3_button_press(button3),
    .candidate4_button_press(button4),

    .leds(led)
);

endmodule
