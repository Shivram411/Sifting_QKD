`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2025 14:51:57
// Design Name: 
// Module Name: MZRL_4_Parallel_Top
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


module MZRL_4_Parallel_Top( input wire [99:0]unknown_alice_bits ,
                            output wire [7:0] counter_value

    );
    
    wire [7:0] counter_value1 , counter_value2 , counter_value3 , counter_value4;
    wire carry_over1 , carry_over2 , carry_over3 , carry_over4; 
        assign counter_value =
    (counter_value1 != 8'd25) ? counter_value1 :
    (counter_value2 != 8'd25) ? (8'd25 + counter_value2) :
    (counter_value3 != 8'd25) ? (8'd50 + counter_value3) :
    (counter_value4 != 8'd25) ? (8'd75 + counter_value4) :
    8'd100;
        
        MZRL_4_Parallel uut1 (.unknown_bits_alice(unknown_alice_bits[24:0]) ,  .carry_over(carry_over1), .counter_value(counter_value1));
        MZRL_4_Parallel uut2 (.unknown_bits_alice(unknown_alice_bits[49:25]) , .carry_over(carry_over2), .counter_value(counter_value2));
        MZRL_4_Parallel uut3 (.unknown_bits_alice(unknown_alice_bits[74:50]) , .carry_over(carry_over3), .counter_value(counter_value3));
        MZRL_4_Parallel uut4 (.unknown_bits_alice(unknown_alice_bits[99:75]) , .carry_over(carry_over4), .counter_value(counter_value4));
        
        
endmodule
