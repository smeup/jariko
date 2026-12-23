      * NATIVE427: FOR loops whose index the old runtime holds. Run by
      * NativeRuntimeTest.forOnIndexesTheOldRuntimeHolds, which keeps the
      * statements with KEPT on the old runtime (they name the index, so
      * the old runtime holds it) and expects the same output on both
      * runtimes and no FOR left to the old one. The indexes: a field of a
      * data structure (NPA), a number of 21 digits (BIG), numbers named by
      * a kept statement (I, K), one with decimals that the loop changes
      * (DEC). The loop runs as the old runtime runs it: start, step once,
      * end read before each pass, then the index incremented.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields below it; S = standalone variable: length, decimals);
      * C = code. FOR I = a BY s TO b (DOWNTO b) = counted loop, ENDFOR
      * its end; ITER = next pass, LEAVE = out of the loop; EVAL =
      * assignment; %CHAR = a number as text; + joins strings; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DDS0              DS
     D NPA                     1      5S 0
     DLIM              S              5  0
     DBIG              S             21  0
     DI                S              3  0
     DK                S              3  0
     DDEC              S              5  2
     DKEPT1            S              3  0
     DRES              S             50    VARYING
      * A field as index, the end a variable: 1234, then NPA is 5
     C                   EVAL      LIM = 4
     C                   EVAL      RES = ''
     C                   FOR       NPA = 1 TO LIM
     C                   EVAL      RES = RES + %CHAR(NPA)
     C                   ENDFOR
     C                   EVAL      RES = RES + ' ' + %CHAR(NPA)
     C     RES           DSPLY
      * 21 digits, BY 2: 2 4 6, then BIG is 8
     C                   EVAL      RES = ''
     C                   FOR       BIG = 2 BY 2 TO 6
     C                   EVAL      RES = RES + %CHAR(BIG) + ' '
     C                   ENDFOR
     C                   EVAL      RES = RES + %CHAR(BIG)
     C     RES           DSPLY
      * DOWNTO by 3, 6 skipped by ITER: 9 3, then I is 0
     C                   EVAL      RES = ''
     C                   FOR       I = 9 BY 3 DOWNTO 1
     C                   EVAL      KEPT1 = I
     C                   IF        I = 6
     C                   ITER
     C                   ENDIF
     C                   EVAL      RES = RES + %CHAR(I) + ' '
     C                   ENDFOR
     C                   EVAL      RES = RES + %CHAR(I)
     C     RES           DSPLY
      * LEAVE at 3: K stays 3
     C                   FOR       K = 1 TO 10
     C                   EVAL      KEPT1 = K
     C                   IF        K = 3
     C                   LEAVE
     C                   ENDIF
     C                   ENDFOR
     C     K             DSPLY
      * Decimals, the index changed in the loop: 1.50 3.00, then 4.00
     C                   EVAL      RES = ''
     C                   FOR       DEC = 1 TO 3
     C                   EVAL      DEC = DEC + 0.5
     C                   EVAL      RES = RES + %CHAR(DEC) + ' '
     C                   ENDFOR
     C                   EVAL      RES = RES + %CHAR(DEC)
     C     RES           DSPLY
     C                   SETON                                        LR
