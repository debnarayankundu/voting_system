module votelogger(
    input clock,
    input reset,
    input mode,

    input candidate1_valid_vote,
    input candidate2_valid_vote,
    input candidate3_valid_vote,
    input candidate4_valid_vote,

    output reg [7:0] candidate1_vote_recvd,
    output reg [7:0] candidate2_vote_recvd,
    output reg [7:0] candidate3_vote_recvd,
    output reg [7:0] candidate4_vote_recvd
);

always @(posedge clock)
begin
    if(reset)
    begin
        candidate1_vote_recvd <= 0;
        candidate2_vote_recvd <= 0;
        candidate3_vote_recvd <= 0;
        candidate4_vote_recvd <= 0;
    end

    else if(mode == 0)
    begin
        if(candidate1_valid_vote)
            candidate1_vote_recvd <= candidate1_vote_recvd + 1;

        if(candidate2_valid_vote)
            candidate2_vote_recvd <= candidate2_vote_recvd + 1;

        if(candidate3_valid_vote)
            candidate3_vote_recvd <= candidate3_vote_recvd + 1;

        if(candidate4_valid_vote)
            candidate4_vote_recvd <= candidate4_vote_recvd + 1;
    end
end

endmodule
