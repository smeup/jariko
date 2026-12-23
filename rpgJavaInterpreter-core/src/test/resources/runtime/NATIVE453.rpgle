      * NATIVE453: %LEN(V) = n, which gives the varying string V a new
      * declared length (it becomes a fixed one), twice. Run by
      * NativeRuntimeTest.resizedStrings, which expects the same output
      * on both runtimes and no statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; a length alone = a string; VARYING = a string of
      * varying length; 5 0 = a number of 5 digits; INZ = the initial
      * value); C = code. EVAL = assignment; %LEN(V) = n as a target
      * resizes V; %LEN = the length; %CHAR = a number as text; DSPLY =
      * the output the test asserts on; SETON LR = end of program.
     DV                S             40    VARYING INZ('North York')
     DN                S              5  0
     DT                S             60    VARYING
     DK                S              5  0 INZ(15)
      * Expected: 10 5 15
     C                   EVAL      N = %LEN(V)
     C                   EVAL      T = %CHAR(N)
     C                   EVAL      %LEN(V) = 5
     C                   EVAL      T = T + ' ' + %CHAR(%LEN(V))
     C                   EVAL      %LEN(V) = K
     C                   EVAL      T = T + ' ' + %CHAR(%LEN(V))
     C     T             DSPLY
     C                   SETON                                        LR
