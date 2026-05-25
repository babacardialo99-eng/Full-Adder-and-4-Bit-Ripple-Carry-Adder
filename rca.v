
 module rca (
    input [3:0] A, B, // 4 bits inputs
    input Cin,
    output [4:0] Y
);

   // internal carry wires between stages. 
   wire C1, C2, C3, C4;
   wire [3:0] S; // S output
// 4-bit Ripple Carry Adder 
    // FA0: A=0; B=0;  Cin=0 -> S0, C1  // FA0 =  first full adder 
    // FA1: A=0; B=0;  Cin=1 -> S1, C2  // FA1 =  second full adder 
    // FA2: A=0; B=1; Cin=0 -> S2, C3  // FA2 =  third full adder 
    // FA3: A=0; B=1; Cin=1 -> S3, C4 // FA3 =  fouth full adder

full_adder FA0 ( // instantiate the first full adder
    .A(A[0]),    // instantiate the first bit of A 
    .B(B[0]),    // instantiate the first bit of B
    .Cin(Cin),   // connect the input carry
    .S(S[0]),    // connect the first bit of sum output 
    .Cout(C1)    // connect the carry output to next full adder
  );

  full_adder FA1 (
    .A(A[1]),  // instantiate the second bit of A
    .B(B[1]),  // instantiate the second bit of B
    .Cin(C1),  // connect the carry from previous full adder
    .S(S[1]),  // connect the second bit of sum output.
    .Cout(C2)  // connect the carry output to the next full adder.      
 );

  full_adder FA2 (
    .A(A[2]), // instantiate the third bit of A
    .B(B[2]), // instantiatte the third bit of B
    .Cin(C2), // connect the carry from previous full adder
    .S(S[2]), // connect the third bit of sum output
    .Cout(C3) // connect the carry output to the next full adder
  );

  full_adder FA3 (
   .A(A[3]), // instantiate the furth bit intput of A
   .B(B[3]), // instantiate the fouth bit input of B
   .Cin(C3), // connect the carry from the previous full adder. 
   .S(S[3]), // connect the 4th bit of sum output. 
   .Cout(C4) // connect the carry output to the next full adder
    );
   
   assign Y = {C4, S[3], S[2], S[1], S[0]}; // finall carry output. 
endmodule
