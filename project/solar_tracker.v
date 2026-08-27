module solar_tracker #(
    parameter WIDTH = 10,
    parameter THRESHOLD = 20
)(
    input  wire                 clk,
    input  wire                 reset,

    input  wire [WIDTH-1:0]     ldr_left,
    input  wire [WIDTH-1:0]     ldr_right,

    input  wire                 limit_left,
    input  wire                 limit_right,

    output reg                  motor_left,
    output reg                  motor_right,
    output reg                  motor_stop
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            motor_left  <= 1'b0;
            motor_right <= 1'b0;
            motor_stop  <= 1'b1;
        end
        else begin

            // Default state: stop
            motor_left  <= 1'b0;
            motor_right <= 1'b0;
            motor_stop  <= 1'b1;

            // Light is stronger on the left
            if ((ldr_left > ldr_right) &&
                ((ldr_left - ldr_right) > THRESHOLD) &&
                !limit_left) begin

                motor_left  <= 1'b1;
                motor_right <= 1'b0;
                motor_stop  <= 1'b0;
            end

            // Light is stronger on the right
            else if ((ldr_right > ldr_left) &&
                     ((ldr_right - ldr_left) > THRESHOLD) &&
                     !limit_right) begin

                motor_left  <= 1'b0;
                motor_right <= 1'b1;
                motor_stop  <= 1'b0;
            end

            // Difference is within threshold
            else begin
                motor_left  <= 1'b0;
                motor_right <= 1'b0;
                motor_stop  <= 1'b1;
            end
        end
    end

endmodule
