      * NATIVE473: calls of programs by a literal name, with PARM lines
      * that pass plain variables or with no PARM, which the native
      * runtime runs without the old statement loop, also one with an
      * error indicator. Run by NativeRuntimeTest.callsOfLiteralNames (the
      * same output with the native runtime on and off, and with the call
      * with the error indicator kept on the old runtime).
      * RPG notes: fixed format, D = declarations, C = code. CALL 'NAME'
      * calls the program NAME; the PARM lines under it pass the variables
      * of their result column by reference: what the called program
      * changes comes back. A program that ends with RETURN (RT) keeps its
      * variables for the next call, one that ends with SETON LR starts
      * again from its initial values. DSPLY = the output the test asserts
      * on, SETON LR = end of program.
     D N               S              7  0 INZ(10)
     D S               S             10    INZ('START')
     D C               S              5  0
     D Msg             S             50
      * NATC473A adds 1 to N, puts 'CHANGED' in S and gives in C how many
      * times it ran: it ends in RT, so the second call counts 2
     C                   CALL      'NATC473A'
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
     C                   EVAL      S = 'AGAIN'
     C                   CALL      'NATC473A'
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
      * N changed here is passed as changed: 22 after the call
     C                   EVAL      N = N + 10
      * NATC473B does the same but ends with SETON LR: each call counts 1
     C                   CALL      'NATC473B'
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
     C                   CALL      'NATC473B'
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
      * NATC473C has no parameters: called with no PARM, it shows a line
     C                   CALL      'NATC473C'
      * NATC473D has two parameters and doubles the first: passed three,
      * the third is ignored; passed one, the second is not passed
     C                   CALL      'NATC473D'
     C                   PARM                    N
     C                   PARM                    S
     C                   PARM                    C
     C                   EXSR      SHOW
     C                   CALL      'NATC473D'
     C                   PARM                    N
     C                   EXSR      SHOW
      * NATJ473 is a Java program the test provides (doping): it adds 100
      * to its parameter
     C                   CALL      'NATJ473'
     C                   PARM                    N
     C                   EXSR      SHOW
      * A program that does not exist, with the error indicator 99: the
      * call is skipped and 99 is set on
     C                   CALL      'NATNOPGM'                           99
     C                   PARM                    N
     C     *IN99         DSPLY
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW shows N, S and C on one line
     C     SHOW          BEGSR
     C                   EVAL      Msg = %CHAR(N) + ' ' + %TRIM(S) + ' ' +
     C                                   %CHAR(C)
     C     Msg           DSPLY
     C                   ENDSR
