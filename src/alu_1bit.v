module alu_1bit (
    input A, B, Cin, S1, S0,
    output RESULT, Cout, ZERO
);

   wire AND_OUT, OR_OUT, XOR_OUT, SUM_OUT, CARRY;

   assign AND_OUT = A & B;
   assign OR_OUT = A | B;
   assign XOR_OUT = A ^ B;
   assign SUM_OUT = A ^ B ^ Cin;
   assign CARRY = (A & B) | (B & Cin) | (A & Cin);
   assign RESULT = (~S1 & ~S0 & AND_OUT) | (~S1 & S0 & OR_OUT) | (S1 & ~S0 & XOR_OUT) | (S1 & S0 & SUM_OUT);
   assign Cout = (S1 & S0 & CARRY);
   assign ZERO = ~RESULT;

endmodule

