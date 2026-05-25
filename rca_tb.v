
module rca_tb;
   // inputs of the 4 bits adder. 
    reg [3:0] A, B; 
    reg       Cin;

   // output for the 4 bits adder. 
    wire [4:0] Y;

// instants  of  rca module. 
  rca myrcaAdder (    
     .A(A),
     .B(B),
     .Cin(Cin),
     .Y(Y)
     ); 
      initial begin
      $dumpfile("rca.vcd");   // tell verilog which file to write 
      $dumpvars(0, rca_tb); // records all signals in the test bench. 

      //Adder has 3 inputs:  A(4 bits) B(4 bits) Cin(1 bit)

      // Case 1: 0 + 0 with  when Cin=0(carry input = 0)
      A = 4'b0000; B = 4'b1000;  Cin = 1'b0; #10; // applies a test input (A=0, B=0, Cin=0) and then waits 10 time units so the adder’s output can be observed.
      $display("%4t A=%b  B=%b  Cin=%b ==> Y=%b", $time, A, B, Cin, Y);

     // Case 2: 0 + 0 with  when Cin=0(carry input = 0)
      A = 4'b0010; B = 4'b1001;  Cin = 1'b0; #10; 
      $display("%4t A=%b  B=%b  Cin=%b ==> Y=%b", $time, A, B, Cin, Y); 

    
      // Case 3: 
      A = 4'b0100; B = 4'b1100; Cin = 1'b0; #10;
      $display("%4t A =%b  B=%b  Cin=%b ==> Y=%b", $time, A, B, Cin, Y);

      // Case 4: 
      A = 4'b0101; B = 4'b0011; Cin = 1'b0; #10;
      $display("%4t A =%b  B=%b  Cin=%b ==> Y=%b", $time, A, B, Cin, Y);
      

      // Case 5: 2 + 2  when Cin = 0(carry input = 0). 
      A = 4'b0110; B = 4'b1010; Cin = 1'b0; #10;
      $display("%4t, A=%b, B=%b, Cin=%b ==> Y=%b", $time, A, B, Cin, Y);
      

     // Case 6: 2 + 2  when Cin = 0(carry input = 0). 
     A = 4'b1110; B = 4'b0111; Cin = 1'b0; #10;
     $display("%4t, A=%b, B=%b, Cin=%b ==> Y=%b", $time, A, B, Cin, Y);


  // Case 7: 2 + 2  when Cin = 0(carry input = 0). 
     A = 4'b1111; B = 4'b1111; Cin = 1'b0; #10;
     $display("%4t, A=%b, B=%b, Cin=%b ==> Y=%b", $time, A, B, Cin, Y);
      
       $finish;
      end
     endmodule