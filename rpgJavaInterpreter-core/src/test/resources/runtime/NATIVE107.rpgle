      * %DEC of a string, natively: a number is converted, a string that
      * is not a number raises status 00105, which MONITOR catches, as on
      * the old runtime. Run by NativeRuntimeTest, which expects 43, then
      * CAUGHT. RPG notes: fixed format, D = declarations (S: string of 5;
      * N: number of 5 digits; K: loop counter), C = code. %DEC(s:5:0) =
      * the string as a number of 5 digits, no decimals; MONITOR ...
      * ON-ERROR 00105 ... ENDMON = try/catch of that status; DO = counted
      * loop; DSPLY = the output; SETON LR = end of program.
     DS                S              5
     DN                S              5  0
     DK                S              3  0
     C     1             DO        2             K
     C                   IF        K = 1
     C                   EVAL      S = '  42'
     C                   ELSE
     C                   EVAL      S = 'X1'
     C                   ENDIF
     C                   MONITOR
     C                   EVAL      N = %DEC(S:5:0) + K
     C     N             DSPLY
     C                   ON-ERROR  00105
     C     'CAUGHT'      DSPLY
     C                   ENDMON
     C                   ENDDO
     C                   SETON                                        LR
