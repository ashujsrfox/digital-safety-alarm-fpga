`timescale 1ns / 1ps

module tb_safety_alarm;
    reg  sw1, sw2;
    wire red_led, red_led_en;
    wire green_led, green_led_en;
    wire buzzer, buzzer_en;

    safety_alarm dut (
        .sw1(sw1),
        .sw2(sw2),
        .red_led(red_led),
        .red_led_en(red_led_en),
        .green_led(green_led),
        .green_led_en(green_led_en),
        .buzzer(buzzer),
        .buzzer_en(buzzer_en)
    );

    initial begin
        $dumpfile("safety_alarm_tb.vcd");
        $dumpvars(0, tb_safety_alarm);

        $display("sw1 sw2 | green_led red_led buzzer | en");
        sw1 = 0; sw2 = 0; #10;
        $display(" %b   %b  |     %b        %b       %b   | %b%b%b", sw1, sw2, green_led, red_led, buzzer, red_led_en, green_led_en, buzzer_en);

        sw1 = 0; sw2 = 1; #10;
        $display(" %b   %b  |     %b        %b       %b   | %b%b%b", sw1, sw2, green_led, red_led, buzzer, red_led_en, green_led_en, buzzer_en);

        sw1 = 1; sw2 = 0; #10;
        $display(" %b   %b  |     %b        %b       %b   | %b%b%b", sw1, sw2, green_led, red_led, buzzer, red_led_en, green_led_en, buzzer_en);

        sw1 = 1; sw2 = 1; #10;
        $display(" %b   %b  |     %b        %b       %b   | %b%b%b", sw1, sw2, green_led, red_led, buzzer, red_led_en, green_led_en, buzzer_en);

        $finish;
    end
endmodule
