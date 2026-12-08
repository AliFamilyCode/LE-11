`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/28/2023 01:35:20 PM
// Design Name: 
// Module Name: le9_tb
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

module test;

  reg en, clk, reset;

  wire [7:0] ones_count; //Contains data for ones place
  wire [7:0] tens_count; //For tens place

  wire tens_en;
  wire fivefour_reset;
  assign fivefour_reset = (ones_count == 8'd9 && tens_count == 8'd4)
  assign tens_en = en && (ones_count == 8'd9); //If enable is on, and reached 9, let the tens counter count 

  programmable_counter U1( // Ones counter
    .clk(clk),
    .reset(reset || reset_count),
    .en(en),
    .terminal_count(8'd9),
    .count(ones_count)
  );

  programmable_counter U2( //Tens counter dependant on ones
    .clk(clk),
    .reset(reset || reset_count),
    .en(tens_en),
    .terminal_count(8'd5),
    .count(tens_count)
  );
  
  initial begin
    en = 0;
    clk = 0;
    reset = 0;
    #2;
    reset = 1;
    #2;
    reset = 0;
    #6;
    en = 1;
    #800;
    $finish;
  end

  always begin
    #10;
    clk = ~clk;
  end

endmodule
