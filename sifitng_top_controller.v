`timescale 1ns / 1ps

module Sifting_top_controller(
    input  wire        clk,
    input  wire        rst,
    input  wire [99:0] unknown_keys,
    input  wire [99:0] alice_basis,
    input  wire [99:0] bob_basis,
    input  wire [99:0] alice_keys,
    output reg  [99:0] sifted_key,
    output reg         sifting_done
);

    reg [6:0]  count;
    reg [100:0]buffer;    // Now a 100-bit buffer

    wire final_sifted_bit;

    // Instantiate one-bit-per-cycle sifting logic
    Sifting_top sifting_inst (
        .unknown_keys(unknown_keys),
        .alice_basis(alice_basis),
        .bob_basis(bob_basis),
        .alice_keys(alice_keys),
        .clk(clk),
        .rst(rst),
        .final_sifted_key(final_sifted_bit)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) 
        begin
            count        <= 0;
            sifted_key   <= 0;
            sifting_done <= 0;
            buffer <=0;
        end
        else if(count == 0)
        begin 
            count <= count + 1;
        end
        else if(count < 101)
        begin
            buffer[count] <= final_sifted_bit ;
            count <= count + 1;
        end
        else
        begin
            count <= 0;
            sifting_done <= 1;
            sifted_key <= buffer[100:1];
        end
    end
   endmodule
