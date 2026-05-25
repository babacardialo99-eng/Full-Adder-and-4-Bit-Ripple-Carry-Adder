
module full_adder  ( 
// declare the input and output in the full adder.
input wire  A,    // input A
input wire  B,    // input B
input wire Cin,   // input C
output wire S,    // output S
output wire Cout  // output C
  );

// minimized form
assign S = A ^ B ^ Cin; // Sum
assign Cout =  (A & B) | ( Cin & (A ^ B));  //Cout = Carry.  "&" = multi. "|" = add


endmodule

 


