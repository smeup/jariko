      * Conditions the native runtime leaves to the old one (here those with
      * %SQRT, which the test keeps on the old runtime), in loops and IFs whose
      * statements run natively: the old runtime must see the values the native
      * statements give. Run by NativeRuntimeTest, with the native runtime off
      * and on: the output must be the same. RPG notes: fixed format, D =
      * declarations (N, K, M: numbers; S: varying string), C = code. %SQRT =
      * square root; EVAL = assignment; DOW = loop while the condition holds,
      * DOU = loop until it holds; FOR, DO = counted loops; IF/ELSEIF/ELSE =
      * branches; + of strings joins them; DSPLY = displayed output (what the
      * test checks); SETON LR = end of program.
     DN                S              5  0
     DK                S              5  0
     DS                S             20    VARYING
     DM                S              5  0
      * N grows natively while it is more than 10 away from 20: up to 10
     C                   EVAL      N = 0
     C                   DOW       %SQRT((N - 20) * (N - 20)) > 10
     C                   EVAL      N = N + 1
     C                   ENDDO
     C     N             DSPLY
      * Until N is at least 13 away from 0: from 10 to 13
     C                   DOU       %SQRT(N * N) >= 13
     C                   EVAL      N = N + 1
     C                   ENDDO
     C     N             DSPLY
      * K from 8 to 12: < when K is more than 1 away from 10, = when it
      * is 10, else >: <>=><
     C                   EVAL      S = ''
     C                   FOR       K = 8 TO 12
     C                   IF        %SQRT((K - 10) * (K - 10)) > 1
     C                   EVAL      S = S + '<'
     C                   ELSEIF    %SQRT((K - 10) * (K - 10)) = 0
     C                   EVAL      S = S + '='
     C                   ELSE
     C                   EVAL      S = S + '>'
     C                   ENDIF
     C                   ENDFOR
     C     S             DSPLY
      * A condition outside loops, which leaves M native: M, 14 after
      * the loop, must be written for the old runtime first: OK
     C                   EVAL      M = 0
     C                   DO        7
     C                   EVAL      M = M + 2
     C                   ENDDO
     C                   IF        %SQRT((M - 20) * (M - 20)) = 6
     C                   EVAL      S = 'OK'
     C                   ELSE
     C                   EVAL      S = 'KO'
     C                   ENDIF
     C     S             DSPLY
     C                   SETON                                        LR
