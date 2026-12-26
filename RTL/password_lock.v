`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 09:31:03 AM
// Design Name: 
// Module Name: password_lock
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module password_lock (
    input clk,
    input rst,
    input enter,
    input [15:0] password,

    output reg door_unlock,
    output reg alarm,
    output reg access_granted
);

    parameter [15:0] SECRET_PASSWORD = 16'h1234;

    reg [1:0] failed_attempts;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            failed_attempts <= 0;
            door_unlock <= 0;
            alarm <= 0;
            access_granted <= 0;
        end

        else if (enter && !alarm) begin

            if (password == SECRET_PASSWORD) begin
                door_unlock <= 1;
                access_granted <= 1;
                failed_attempts <= 0;
            end

            else begin
                door_unlock <= 0;
                access_granted <= 0;

                if (failed_attempts == 2)
                    alarm <= 1;
                else
                    failed_attempts <= failed_attempts + 1;

            end
        end

        else if (!enter) begin
            door_unlock <= 0;
            access_granted <= 0;
        end

    end

endmodule
