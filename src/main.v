(* top *) module safety_alarm (
    (* iopad_external_pin *) input  wire sw1, sw2,
    (* iopad_external_pin *) output wire red_led, red_led_en,
    (* iopad_external_pin *) output wire green_led, green_led_en,
    (* iopad_external_pin *) output wire buzzer, buzzer_en
);
    assign {red_led_en, green_led_en, buzzer_en} = 3'b111;

    assign green_led = ~(sw1 | sw2);              // NOR: Safe when both closed
    assign red_led   = ~(green_led & green_led);  // NAND (NOT): Alarm when either open
    assign buzzer    = red_led;
endmodule
