module Sifting_top(input wire [99:0] unknown_keys, alice_basis, bob_basis , alice_keys,
input wire clk , rst,
output wire final_sifted_key);
  wire [7:0] detected_bits;
  wire basis_bits_to_alice;
  wire sifted_key_ab , sifted_key_ba;
  wire result_from_alice;
  wire basis_match;
  // Inputs for Alice and Bob via 
  

  // Instantiate Bob
  Sifting_Bob bob (
    .unknown_alice_bits(unknown_keys),
    .basis_bits_of_bob(bob_basis),
    .alice_data(sifted_key_ab), // feedback from Alice
    .clk(clk), .rst(rst),
    .detected_bits(detected_bits),
    .basis_bits_to_alice(basis_bits_to_alice),
    .sifted_key(final_sifted_key),
    .basis_match(basis_match),
    .result_from_alice(result_from_alice)
  );

  // Instantiate Alice
  Sifting_Alice alice (
    .mzrl_bob(detected_bits),
    .basis_bits_alice(alice_basis),
    .keys(alice_keys),
    .rst(rst),
    .clk(clk),
    .basis_bits_from_bob(basis_bits_to_alice),
    .sifted_key_to_bob(sifted_key_ab),
    .basis_match(result_from_alice)
  );

endmodule