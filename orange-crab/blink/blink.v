module blink (
  input wire clk48,
  output wire rgb_led0_r,
  output wire rgb_led0_g,
  output wire rgb_led0_b
);
  reg [25:0] count = 0;

  always @(posedge clk48)
    count <= count + 1;

  assign rgb_led0_r = 1;
  assign rgb_led0_g = ~count[25];
  assign rgb_led0_b = 1;
endmodule
