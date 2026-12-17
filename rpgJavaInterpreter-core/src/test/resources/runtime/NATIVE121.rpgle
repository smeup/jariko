      * NATIVE121: %SCAN with a length on the native runtime. Only the
      * first start - 1 + length characters of the source are searched.
      * Run by NativeRuntimeTest.scanWithLength, which expects the same
      * output on both runtimes (see the expected values below) and checks
      * that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 20 = 20 characters, 3 0 = number of 3 digits with 0
      * decimals; VARYING = string of varying length); C = code. EVAL =
      * assignment. %SCAN(value:source:start:length) = position of value
      * in source (1-based), 0 when not found; %CHAR = number as text;
      * DO n I ... ENDDO = loop with I from 1 to n; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DS                S             20    INZ('ABCABCABC')
     DV                S             10    VARYING INZ('ABC')
     DI                S              3  0
     DN                S              3  0
     DP                S              3  0
     DR                S             30    VARYING
      * 1. Literal start and length: 'C' within 'ABCABC' from 4. Expected: 6
     C                   EVAL      P = %SCAN('C':S:4:3)
     C                   EVAL      R = %CHAR(P)
     C     R             DSPLY
      * 2. The length stops before the occurrence. Expected: 0
     C                   EVAL      P = %SCAN('C':S:4:2)
     C                   EVAL      R = %CHAR(P)
     C     R             DSPLY
      * 3. Length without start (start 1). Expected: 0 then 3
     C                   EVAL      P = %SCAN('C':S:1:2)
     C                   EVAL      R = %CHAR(P)
     C                   EVAL      P = %SCAN('C':S:1:3)
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C     R             DSPLY
      * 4. Start and length from variables, in a loop: counts the 'ABC'
      * found within the first I + 2 characters from I. Expected: 3
     C                   EVAL      N = 0
     C                   DO        7             I
     C                   IF        %SCAN(V:S:I:3) > 0
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * 5. A length computed by an expression (I is 8 after the loop, so
      * the length is 3); an empty searched value. Expected: 7 4
     C                   EVAL      P = %SCAN('ABC':S:7:I - 5)
     C                   EVAL      R = %CHAR(P)
     C                   EVAL      P = %SCAN('':S:4:2)
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C     R             DSPLY
     C                   SETON                                        LR
