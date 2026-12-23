      * NATIVE456: %INT of a division by zero, which fails on the old
      * runtime. Run by NativeRuntimeTest.intOfDivisionByZero, which
      * expects the same error on both runtimes, natively.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 8 0 = a number of 8 digits; a length alone = a
      * string); C = code. EVAL = assignment; %INT = the integer part;
      * %CHAR = a number as text; DSPLY = the output; SETON LR = end of
      * program.
     DN                S              8  0
     DR                S             20
     C                   EVAL      R = %CHAR(%INT(10 / N))
     C     R             DSPLY
     C                   SETON                                        LR
