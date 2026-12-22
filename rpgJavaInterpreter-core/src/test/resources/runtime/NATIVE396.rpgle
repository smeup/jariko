      * NATIVE396: Z-ADD of figurative constants (*ZEROS, *HIVAL,
      * *LOVAL) into numbers that a Z-ADD of the main program defines
      * (a length in columns 64-68). Run by
      * NativeRuntimeTest.figurativeZAddIntoDefined, which expects the
      * same output on both runtimes (the old runtime's) and no
      * statement left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; VARYING = string of varying length); C = code. Z-ADD
      * X Y = Y gets the number X; Z-ADD 12 C 2 0 also defines C, a
      * number of 2 digits with 0 decimals. *ZEROS = zero, *HIVAL = the
      * largest value of the field (99 for 2 0), *LOVAL = the smallest
      * (-99). EVAL = assignment; 'A' + B = text A followed by B; %CHAR =
      * number as text; DSPLY = the output the test asserts on; SETON LR
      * = end of program.
     DR                S             60    VARYING
      * C defined with 12, then zeroed; D defined by Z-ADD *ZEROS itself.
      * Expected: 0 .00
     C                   Z-ADD     12            C                 2 0
     C                   Z-ADD     *ZEROS        C
     C                   Z-ADD     *ZEROS        D                 5 2
     C                   EVAL      R = %CHAR(C) + ' ' + %CHAR(D)
     C     R             DSPLY
      * Expected: 99 -999.99 1
     C                   Z-ADD     *HIVAL        C
     C                   Z-ADD     *LOVAL        D
     C                   Z-ADD     1             E                 1 0
     C                   EVAL      R = %CHAR(C) + ' ' + %CHAR(D) + ' ' +
     C                             %CHAR(E)
     C     R             DSPLY
     C                   SETON                                        LR
