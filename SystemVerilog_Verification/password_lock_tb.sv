// Code your testbench here
// or browse Examples
module password_lock_tb;

    // DUT signals
    logic clk;
    logic rst;
    logic enter;
    logic [15:0] password;

    logic door_unlock;
    logic alarm;
    logic access_granted;

    localparam logic [15:0] SECRET = 16'h1234;

    // Instantiate hardware
    password_lock dut (
        .clk(clk),
        .rst(rst),
        .enter(enter),
        .password(password),
        .door_unlock(door_unlock),
        .alarm(alarm),
        .access_granted(access_granted)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;


    // CLASS 1: Random password generator

    class password_generator;

        rand bit [15:0] generated_password;

        function new();
            generated_password = 0;
        endfunction

        function void display_password();
            $display("Generated Password = %h",
                     generated_password);
        endfunction

    endclass


    // Reference model variables

    int model_failures;
    bit model_locked;


    // FUNCTION: Predict expected access

    function automatic bit expected_access(
        input bit [15:0] pwd,
        input bit locked
    );

        expected_access = (pwd == SECRET) && !locked;

    endfunction


    // TASK 1: Reset system

    task automatic reset_system();

        @(negedge clk);
        rst = 1;
        enter = 0;

        repeat (2) @(posedge clk);

        @(negedge clk);
        rst = 0;

        model_failures = 0;
        model_locked = 0;

        $display("System Reset Completed");

    endtask


    // TASK 2: Apply password and verify outputs

    task automatic login_attempt(input bit [15:0] pwd);

        bit expected_unlock;

        expected_unlock = expected_access(pwd, model_locked);

        // Update reference model
        if (!model_locked) begin

            if (pwd == SECRET)
                model_failures = 0;

            else if (model_failures == 2)
                model_locked = 1;

            else
                model_failures++;

        end

        @(negedge clk);

        password = pwd;
        enter = 1;

        @(posedge clk);
        #1;

        // Output checker
        if (door_unlock !== expected_unlock)
            $error("Door unlock mismatch!");

        if (access_granted !== expected_unlock)
            $error("Access granted mismatch!");

        if (alarm !== model_locked)
            $error("Alarm mismatch!");

        else
            $display("PASS: Password=%h Door=%b Alarm=%b",
                     pwd, door_unlock, alarm);

        @(negedge clk);
        enter = 0;

    endtask


    // MAIN TEST

    password_generator pg;

    initial begin

        pg = new();

        reset_system();

        // Correct password
        login_attempt(16'h1234);

        // Random incorrect passwords
        repeat (3) begin

            if (!pg.randomize())
                $fatal(1, "Randomization failed!");

            // Prevent accidental correct password
            if (pg.generated_password == SECRET)
                pg.generated_password = SECRET ^ 16'h0001;

            pg.display_password();

            login_attempt(pg.generated_password);

        end

        // Correct password after lockout
        login_attempt(16'h1234);

        $display("Verification Completed");

        #10;
        $finish;

    end

endmodule