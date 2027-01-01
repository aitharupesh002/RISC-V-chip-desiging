\m5_TLV_version 1d: tl-x.org
\m5
   // Assignment 2: Y = (A + B) x C + D, three pipeline stages
   // A. Rupesh, 24eg104e34
\SV
   m5_makerchip_module
\TLV
   |calc
      @1
         $reset = *reset;
         // A new input is accepted every cycle once reset is released
         $valid_in = ! $reset;
      ?$valid_in
         @1
            // Operands from the Student ID
            $a[6:0] = 7'd10;
            $b[6:0] = 7'd4;
            $c[6:0] = 7'd34;
            $d[5:0] = 6'd12;
            // Stage 1: add
            $sum[7:0] = {1'b0, $a} + {1'b0, $b};
         @2
            // Stage 2: multiply
            $prod[14:0] = {7'b0, $sum} * {8'b0, $c};
         @3
            // Stage 3: add D
            $y[14:0] = $prod + {9'b0, $d};
      @3
         $valid_out = $valid_in;

   *passed = *cyc_cnt > 30;
   *failed = 1'b0;
\SV
   endmodule
