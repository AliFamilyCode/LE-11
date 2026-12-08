`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/28/2023 01:35:37 PM
// Design Name: 
// Module Name: le9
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

module state_cntr(
    input clk,
    input reset,
    input en,
    input [7:0] terminal_count,
    output reg [7:0] count
);

always @(posedge clk or posedge reset) begin
    if (reset == 1'b1) 
        count <= 8'd0; //Reset instantly regardless of clock

    else if (en == 1'b1) begin //Only count if enable is on, otherwise wait
        if (count == terminal_count)
            count <= 8'd0; // If just reached the number to stop counting, reset counter to zero
        else
            count <= count + 1'b1; //Else keep counting
    end
end

endmodule
