 module full_adder_tb;

 // STEP 1: 1 bit full adder

reg  A, B, Cin ;   // connect the full addder inputs. 
wire S, Cout;      // Output from the full Adder. 

// instantiate the whole circuit.  
full_adder myAdder (       //  myAdder = name of the instance. 

  // connect the test bench to the full adder. 
   .A(A),
   .B(B),
   .Cin(Cin),

   // connect the full Adder outputs 
   .S(S),        // full adder S connected to TestBench S.
   .Cout(Cout)  // full adder Cout connected to TestBench Cout.
    );
 initial begin
    $dumpfile("full_adder.vcd");       // tells Verilog which file to write
    $dumpvars(0, full_adder_tb);       // records all signals in testbench
    $monitor("%b + %b + %b = %b, Cout = %b", A, B, Cin, S, Cout);
        A=0; B=0; Cin=0; #10;
        A=0; B=0; Cin=0; #10;
        A=0; B=1; Cin=0; #10;
        A=0; B=1; Cin=0; #10;
        A=1; B=0; Cin=0; #10;
        A=1; B=0; Cin=0; #10;
        A=1; B=1; Cin=0; #10;
        A=1; B=1; Cin=0; #10;

        $finish;
   end

endmodule


