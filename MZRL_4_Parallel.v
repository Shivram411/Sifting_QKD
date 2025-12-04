`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2025 14:36:52
// Design Name: 
// Module Name: MZRL_4_Parallel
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


module MZRL_4_Parallel( input wire [24:0]unknown_bits_alice ,           
              output wire carry_over,
              output wire [7:0]counter_value
            

    );
    assign counter_value = unknown_bits_alice[0]? 8'd0 :
                           unknown_bits_alice[1]? 8'd1 :
                           unknown_bits_alice[2]? 8'd2 :
                           unknown_bits_alice[3]? 8'd3 :
                           unknown_bits_alice[4]? 8'd4 :
                           unknown_bits_alice[5]? 8'd5 :
                           unknown_bits_alice[6]? 8'd6 :
                           unknown_bits_alice[7]? 8'd7 :
                           unknown_bits_alice[8]? 8'd8 :
                           unknown_bits_alice[9]? 8'd9 :
                           unknown_bits_alice[10]? 8'd10 :
                           unknown_bits_alice[11]? 8'd11 :
                           unknown_bits_alice[12]? 8'd12 :
                           unknown_bits_alice[13]? 8'd13 :
                           unknown_bits_alice[14]? 8'd14 :
                           unknown_bits_alice[15]? 8'd15 :
                           unknown_bits_alice[16]? 8'd16 :
                           unknown_bits_alice[17]? 8'd17 :
                           unknown_bits_alice[18]? 8'd18 :
                           unknown_bits_alice[19]? 8'd19 :
                           unknown_bits_alice[20]? 8'd20 :
                           unknown_bits_alice[21]? 8'd21 :
                           unknown_bits_alice[22]? 8'd22 :
                           unknown_bits_alice[23]? 8'd23 :
                           unknown_bits_alice[24]? 8'd24 : 8'd25;
                           
     assign carry_over = counter_value == 8'd25 ? 1 : 0;
                           
                          
                           
                            
endmodule
