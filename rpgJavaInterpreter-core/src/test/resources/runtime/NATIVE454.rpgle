      * NATIVE454: += of strings, %DIFF of two date literals, %INT of a
      * division, %EDITC with the edit code Y of a decimal literal and
      * the sum of two arrays of strings (element by element).
      * Run by NativeRuntimeTest.stringPlusDiffIntAndEditcY, which
      * expects the same output on both runtimes and no statement left
      * to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; a length alone = a string; VARYING = a string of
      * varying length; 8 0 = a number of 8 digits; INZ = the initial
      * value); C = code. EVAL = assignment; S += X = S = S + X, the
      * concatenation (a varying string keeps its trailing blanks);
      * %DIFF(A:B:*D) = the days from date B to date A; %INT = the
      * integer part; %EDITC(N:'Y') = N edited as a date (nn/nn/nn);
      * DIM(n) = array of n elements; A + B of arrays = A(i) + B(i);
      * %CHAR = a value as text; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DT                S             20    VARYING
     DF                S              6
     DN                S              8  0 INZ(3)
     DD                S             10  0
     DR                S             40    VARYING
     DSA1              S              1    DIM(3)
     DSA2              S              2    DIM(4)
     DRS               S              2    DIM(4) INZ('zz')
      * Expected: [x <] [ab    ]
     C                   EVAL      T = 'x '
     C                   EVAL      T += '<'
     C                   EVAL      F = 'ab'
     C                   EVAL      F += 'cd'
     C                   EVAL      R = '[' + T + '] [' + F + ']'
     C     R             DSPLY
      * Expected: 40208
     C                   EVAL      D = %DIFF(D'2010-02-01':D'1900-01-01':*D)
     C     D             DSPLY
      * 10 / 3 = 3.33...: expected 3
     C                   EVAL      R = %CHAR(%INT(10 / N))
     C     R             DSPLY
      * Expected: [12/34/56] [ 0/00/00]
     C                   EVAL      R = '[' + %EDITC(1234.56:'Y') + '] ['
     C                                 + %EDITC(0000.00:'Y') + ']'
     C     R             DSPLY
      * RS = SA1 + SA2: the first 3 elements concatenated, RS(4) stays.
      * Expected: [A |B | C|zz]
     C                   EVAL      SA1(1) = 'A'
     C                   EVAL      SA1(2) = 'B'
     C                   EVAL      SA2(3) = 'C'
     C                   EVAL      RS = SA1 + SA2
     C                   EVAL      R = '[' + RS(1) + '|' + RS(2) + '|' + RS(3)
     C                                 + '|' + RS(4) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
