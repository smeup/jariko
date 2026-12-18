      * NATIVE166: IN and OUT in a procedure that runs natively, in a
      * loop: IN of a data area of the program, OUT of it after the
      * procedure changes it, IN of a variable that is no data area
      * with an LO indicator. Run by NativeRuntimeTest.dataAreasIn-
      * Procedures, with test callbacks for the data areas: it expects
      * the same output and the same writes on both runtimes (values in
      * the comments) and no statement left to the old runtime.
      *
      * RPG notes: see NATIVE52 (*DTAARA DEFINE AREA1 S = S is the data
      * area AREA1; IN S = read it into S, the test callback gives
      * R<n>:AREA1 at its n-th read; OUT S = write S to it, the test
      * records AREA1=value; 50 in the LO columns of IN = the indicator
      * turned on when IN fails) and NATIVE156 (PR/PI and P ... B/E = a
      * procedure, its D lines are its local data, VALUE = parameter
      * passed by value, RETURN = its value; DO n K ... ENDDO = loop with
      * K from 1 to n). *IN50 = indicator 50; EVAL = assignment, + of
      * strings joins them; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DS                S             10
     DX                S             10
     DR                S             80    VARYING
     DLOOP             PR            80    VARYING
     DpN                             10I 0 VALUE
     C     *DTAARA       DEFINE    AREA1         S
      * R1:AREA1,1;R2:AREA1,1;R3:AREA1,1; (writes AREA1=W1, W2, W3)
     C                   EVAL      R = LOOP(3)
     C     R             DSPLY
      * S of the program, the last value LOOP gave it: W3
     C     S             DSPLY
     C                   SETON                                        LR
      * LOOP(n): n times, reads AREA1 into S and adds it to the result,
      * writes 'W' and the count to AREA1, then reads X (no data area:
      * IN fails and turns on 50, added to the result)
     PLOOP             B
     DLOOP             PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DOUT              S             80    VARYING
     C                   DO        pN            K
     C                   IN        S
     C                   EVAL      OUT = OUT + %TRIM(S) + ','
     C                   EVAL      S = 'W' + %CHAR(K)
     C                   OUT       S
     C                   EVAL      *IN50 = *OFF
     C                   IN        X                                    50
     C                   IF        *IN50
     C                   EVAL      OUT = OUT + '1;'
     C                   ELSE
     C                   EVAL      OUT = OUT + '0;'
     C                   ENDIF
     C                   ENDDO
     C                   RETURN    OUT
     PLOOP             E
