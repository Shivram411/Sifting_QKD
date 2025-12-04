`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2025 19:44:35
// Design Name: 
// Module Name: Sifting_Alice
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


module Sifting_Alice( input wire [7:0]mzrl_bob ,
                      input wire [99:0]basis_bits_alice,
                      input wire [99:0]keys, // from tb
                      input wire rst,clk,
                      input wire basis_bits_from_bob,
                      output wire sifted_key_to_bob,
                      output wire basis_match
                      

    );
            wire detected_key;
           
            assign detected_key = rst? 0: keys[mzrl_bob]; // end of bit sifting
          
            //basis comparison
            
            assign sifted_key_to_bob = rst? 0 :(basis_bits_from_bob == basis_bits_alice[mzrl_bob]) ? detected_key : 0 ;
            assign basis_match =     rst? 0 :  (basis_bits_from_bob == basis_bits_alice[mzrl_bob]) ? 1 : 0 ; 
            
endmodule
