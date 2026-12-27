module alu_1bit_tb;

   reg A, B, Cin, S1, S0;
   wire RESULT, Cout, ZERO;

   alu_1bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .S1(S1),
        .S0(S0),
        .RESULT(RESULT),
        .Cout(Cout),
        .ZERO(ZERO)
   ); 

     initial begin
        
         $dumpfile("simulation/alu_1bit.vcd");
         $dumpvars(0, alu_1bit_tb);

        // Complete output display
        $display("S1 S0 | A B Cin | RESULT Cout ZERO");
        $display("-----------------------------------");

        // AND operation
        S1 = 0; S0 = 0;
        A = 0; B = 0; Cin = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 0; B = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        // OR operation
        S1 = 0; S0 = 1;
        A = 0; B = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 0; B = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        // XOR operation
        S1 = 1; S0 = 0;
        A = 0; B = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 0; B = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        // ADD operation
        S1 = 1; S0 = 1;
        A = 0; B = 0; Cin = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 0; B = 0; Cin = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 0; B = 1; Cin = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 0; B = 1; Cin = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 0; Cin = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 0; Cin = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 1; Cin = 0;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        A = 1; B = 1; Cin = 1;
        #10;
        $display("%b  %b  | %b %b  %b  |   %b      %b     %b", S1, S0, A, B, Cin, RESULT, Cout, ZERO);

        $finish;

     end

endmodule

