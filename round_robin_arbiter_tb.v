`timescale 1ns/1ps

module round_robin_arbiter #(
    parameter NUM_REQUESTERS = 4
)(
    input  wire                      clk,
    input  wire                      rst_n,
    input  wire [NUM_REQUESTERS-1:0] req,
    output reg  [NUM_REQUESTERS-1:0] grant
);

    integer i;
    integer idx;

    reg [$clog2(NUM_REQUESTERS)-1:0] pointer;

    reg [NUM_REQUESTERS-1:0] next_grant;
    reg [$clog2(NUM_REQUESTERS)-1:0] next_pointer;

    always @(*) begin

        next_grant   = {NUM_REQUESTERS{1'b0}};
        next_pointer = pointer;

        // Round-robin search
        for (i = 1; i <= NUM_REQUESTERS; i = i + 1) begin

            idx = pointer + i;

            if (idx >= NUM_REQUESTERS)
                idx = idx - NUM_REQUESTERS;

            if ((req[idx] == 1'b1) &&
                (next_grant == {NUM_REQUESTERS{1'b0}})) begin

                next_grant[idx] = 1'b1;
                next_pointer    = idx;
            end
        end
    end

    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin
            grant   <= {NUM_REQUESTERS{1'b0}};
            pointer <= {($clog2(NUM_REQUESTERS)){1'b0}};
        end

        else begin
            grant   <= next_grant;
            pointer <= next_pointer;
        end

    end

endmodule
