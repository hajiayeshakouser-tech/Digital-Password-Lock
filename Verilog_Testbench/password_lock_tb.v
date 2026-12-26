`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 09:48:06 AM
// Design Name: 
// Module Name: password_lock_tb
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


module password_lock_tb;

    // 1. Declare testbench signals

    reg clk;
    reg rst;
    reg enter;
    reg [15:0] password;

    wire door_unlock;
    wire alarm;
    wire access_granted;


    // 2. Instantiate the hardware

    password_lock dut (
        .clk(clk),
        .rst(rst),
        .enter(enter),
        .password(password),
        .door_unlock(door_unlock),
        .alarm(alarm),
        .access_granted(access_granted)
    );


    // 3. Generate clock

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end


    // 4. Task to submit password

    task login_attempt;
        input [15:0] pwd;

        begin
            @(negedge clk);

            password = pwd;
            enter = 1;

            @(posedge clk);
            #1;

            $display("Password = %h | Door = %b | Access = %b | Alarm = %b",
                     password, door_unlock, access_granted, alarm);

            @(negedge clk);
            enter = 0;

        end
    endtask


    // 5. Apply test cases

    initial begin

        // Initialize signals

        rst = 1;
        enter = 0;
        password = 0;

        #12;
        rst = 0;

        // Test 1: Correct password

        login_attempt(16'h1234);

        // Test 2: Incorrect password

        login_attempt(16'hABCD);

        // Test 3: Incorrect password

        login_attempt(16'h5678);

        // Test 4: Third incorrect password

        login_attempt(16'h9999);

        // Test 5: Correct password after alarm

        login_attempt(16'h1234);

        #10;

        $finish;

    end

endmodule
