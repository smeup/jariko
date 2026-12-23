      * NATIVE343: a DO *HIVAL loop whose index has decimals. The index
      * D (5 digits, 2 decimals) starts at 1.50 and grows by 1; the
      * loop is left when it passes 4. Run by
      * NativeRuntimeTest.doHivalDecimalIndex, which expects the same
      * output on both runtimes and no statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 5 2 = zoned number of 5 digits, 2 decimals); C =
      * code; "start DO limit index" loops with index from start up
      * to limit, adding 1 at every pass; LEAVE = break; EVAL =
      * assignment; %CHAR = a number as a string; DSPLY = output;
      * SETON LR = end of program.
     D S               S             50    VARYING
     D D               S              5  2
      * Expected: "D: 1.50 2.50 3.50 4.50" then "D=4.50".
     C                   EVAL      S = 'D:'
     C     1.5           DO        *HIVAL        D
     C                   EVAL      S = S + ' ' + %CHAR(D)
     C                   IF        D > 4
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C     S             DSPLY
     C                   EVAL      S = 'D=' + %CHAR(D)
     C     S             DSPLY
     C                   SETON                                        LR
