      * DSPERF03: performance of QUALIFIED and LIKEDS data structures
      * the way business programs use them: an order line ORD whose
      * fields (DS.FIELD) are written and read in a loop, numbers
      * summed into the fields of a second structure TOT, strings
      * built from the fields. Run by DSPerformanceTest.executeDSPERF03
      * (a performance test), which checks the displayed checksum.
      * The DSPERF03 to DSPERF07 programs measure data structures for
      * the native runtime (docs/native_runtime_perf_baseline.md).
      *
      * RPG notes for readers who know Java (shared by DSPERF03 to
      * DSPERF07):
      * - fixed format: the column decides what a line means. A '*' in
      *   column 7 starts a comment, like this one
      * - "D" lines declare data. S = standalone variable; 10 = string
      *   of 10 characters; 7 0 = number of 7 digits, none decimal;
      *   9 2 = 9 digits, 2 of them decimal. DS = data structure (like a
      *   struct whose fields share one string of bytes), the lines under
      *   it are its fields. QUALIFIED = its fields are named DS.FIELD;
      *   LIKEDS(X) = a structure with the fields of X and its own
      *   storage. DIM(n) = array of n elements, X(I) = element I (from
      *   1). OVERLAY(F:p) = a field over the bytes of field F from
      *   position p. OCCURS(n) = n copies of the structure, OCCUR
      *   selects the current one
      * - "C" lines are code. EVAL = assignment (+= adds); DO = counted
      *   loop (factor 1 the start, factor 2 the end, the result the
      *   index) closed by ENDDO; IF/ELSE/ENDIF as in Java; CLEAR =
      *   blanks and zeros; MOVEL = copy over the left of the result
      * - %REM = remainder, %CHAR = number as text, %TRIM = without
      *   blanks around, %SUBST(S:p:n) = substring; + joins strings
      * - DSPLY writes a line which the Java test checks; SETON LR ends
      *   the program
     DORD              DS                  QUALIFIED
     D  COD                          10
     D  DES                          30
     D  QTA                           7  0
     D  PRZ                           9  2
     D  IMP                          11  2
     DTOT              DS                  LIKEDS(ORD)
     DI                S              7  0
     DN                S              7  0
     DR                S             80
      * 300000 order lines: quantity 1 to 50, price a quarter of it,
      * amount quantity * price; code 'A' + I mod 1000, description
      * code/quantity. TOT.QTA and TOT.IMP sum them; N counts the
      * lines of code 'A7' and TOT.DES keeps the description of the
      * last one. Expected: 7650000 64387500.00 300 A7/8
     C     1             DO        300000        I
     C                   EVAL      ORD.QTA = %REM(I:50) + 1
     C                   EVAL      ORD.PRZ = ORD.QTA * 0.25
     C                   EVAL      ORD.IMP = ORD.QTA * ORD.PRZ
     C                   EVAL      ORD.COD = 'A' + %CHAR(%REM(I:1000))
     C                   EVAL      ORD.DES = %TRIM(ORD.COD) + '/'
     C                                       + %CHAR(ORD.QTA)
     C                   EVAL      TOT.QTA = TOT.QTA + ORD.QTA
     C                   EVAL      TOT.IMP += ORD.IMP
     C                   IF        ORD.COD = 'A7'
     C                   EVAL      N = N + 1
     C                   EVAL      TOT.DES = ORD.DES
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = %CHAR(TOT.QTA) + ' ' + %CHAR(TOT.IMP)
     C                             + ' ' + %CHAR(N) + ' ' + %TRIM(TOT.DES)
     C     R             DSPLY
     C                   SETON                                        LR
