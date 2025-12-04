`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2025 12:00:02
// Design Name: 
// Module Name: Sifting_Bob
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


module Sifting_Bob(input wire [99:0] unknown_alice_bits, // from tb ; 0 if not detected , 1 if detected
                   input wire [99:0]basis_bits_of_bob,   //from tb      
                   input wire alice_data, // the bit value if both detection and basis match is true
                   input wire clk , rst ,
                   output wire [7:0]detected_bits,   // for a input set of 100 bits , only 1 bit is detected
                   output wire basis_bits_to_alice, // the basis of the detected bit
                   output wire sifted_key,
                   output wire basis_match, 
                   input wire result_from_alice  ); 
                   
                    
                  
                   MZRL_4_Parallel_Top uut1(.unknown_alice_bits(unknown_alice_bits) , .counter_value(detected_bits));
                   
                   //Basis Sifting
                   assign basis_bits_to_alice = basis_bits_of_bob[detected_bits];
                   
                   assign sifted_key =  (result_from_alice)? alice_data : 0 ;
                   assign basis_match = (result_from_alice)? 1 : 0;
                   
                   
                   endmodule
                   
