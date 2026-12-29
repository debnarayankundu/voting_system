module buttoncontrol(
    input clock,
    input button,
    input reset,
    output reg valid_vote
);

reg [30:0] counter;
reg vote_done;

always @(posedge clock)
begin
    if(reset)
    begin
        counter <= 0;
        valid_vote <= 0;
        vote_done <= 0;
    end
    else
    begin
        valid_vote <= 0;

        if(!button)
        begin
            counter <= 0;
            vote_done <= 0;
        end

        else if(!vote_done)
        begin
            if(counter < 100000001)
                counter <= counter + 1;

            if(counter == 100000000)
            begin
                valid_vote <= 1;
                vote_done <= 1;
            end
        end
    end
end

endmodule
