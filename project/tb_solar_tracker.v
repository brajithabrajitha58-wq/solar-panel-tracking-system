`timescale 1ns/1ps

module tb_solar_tracker;

    reg clk;
    reg reset;

    reg [9:0] ldr_left;
    reg [9:0] ldr_right;

    reg limit_left;
    reg limit_right;

    wire motor_left;
    wire motor_right;
    wire motor_stop;

    solar_tracker #(
        .WIDTH(10),
        .THRESHOLD(20)
    ) uut (
        .clk(clk),
        .reset(reset),

        .ldr_left(ldr_left),
        .ldr_right(ldr_right),

        .limit_left(limit_left),
        .limit_right(limit_right),

        .motor_left(motor_left),
        .motor_right(motor_right),
        .motor_stop(motor_stop)
    );

    // 10 ns clock
    always #5 clk = ~clk;

    initial begin

        $monitor(
            "TIME=%0t | LEFT=%0d | RIGHT=%0d | "
            "MOTOR_LEFT=%b | MOTOR_RIGHT=%b | STOP=%b",
            $time,
            ldr_left,
            ldr_right,
            motor_left,
            motor_right,
            motor_stop
        );

        clk = 0;
        reset = 1;

        ldr_left = 0;
        ldr_right = 0;

        limit_left = 0;
        limit_right = 0;

        #20;
        reset = 0;

        // Left LDR receives more light
        #20;
        ldr_left = 800;
        ldr_right = 500;

        // Right LDR receives more light
        #40;
        ldr_left = 450;
        ldr_right = 750;

        // Almost equal light
        #40;
        ldr_left = 600;
        ldr_right = 610;

        // Left side again
        #40;
        ldr_left = 900;
        ldr_right = 400;

        // Test right limit
        #40;
        limit_right = 1;
        ldr_left = 400;
        ldr_right = 900;

        // Release right limit
        #40;
        limit_right = 0;

        #40;

        $finish;
    end

endmodule
