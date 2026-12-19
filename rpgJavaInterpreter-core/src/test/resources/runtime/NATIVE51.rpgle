      * MONITOR, natively. Run by NativeRuntimeTest, with the native
      * runtime off and on: the output must be the same (expected values
      * in the comments). RPG notes: fixed format, D = declarations (DIM =
      * array), C = code. MONITOR ... ON-ERROR codes ... ENDMON is
      * try/catch: an error in the MONITOR part runs the first ON-ERROR
      * whose codes match the error status (00102 = division by zero,
      * 00105 = invalid characters, *PROGRAM = any program error, no
      * code = any error); with no match the error goes on outward. Every
      * error here is a division by zero (Z is 0).
      * EXSR/BEGSR = subroutine call, LEAVE = break, EVAL = assignment,
      * %CHAR = number as text, + of strings joins them, FOR = loop, DSPLY
      * = displayed output (what the test checks), SETON LR = end of
      * program.
     DA                S              3  0 DIM(3)
     DN                S              5  0
     DZ                S              5  0
     DI                S              3  0
     DK                S              3  0
     DR                S             40    VARYING
     C                   FOR       K = 1 TO 2
      * Division by zero after N = 7: the second ON-ERROR, N still 7:
      * DIV 7
     C                   EVAL      N = 0
     C                   MONITOR
     C                   EVAL      N = 7
     C                   EVAL      N = N / Z
     C                   EVAL      R = 'NONE'
     C                   ON-ERROR  00105
     C                   EVAL      R = 'BAD'
     C                   ON-ERROR  00102
     C                   EVAL      R = 'DIV ' + %CHAR(N)
     C                   ENDMON
     C     R             DSPLY
      * Division by zero in a subroutine: *PROGRAM: BAD
     C                   MONITOR
     C                   EXSR      BADDEC
     C                   EVAL      R = 'NONE'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'BAD'
     C                   ENDMON
     C     R             DSPLY
      * Nested: the inner ON-ERROR is for 00105 only, so the error
      * reaches the outer one, with no code: OUTER
     C                   MONITOR
     C                   MONITOR
     C                   EVAL      N = 1 / Z
     C                   ON-ERROR  00105
     C                   EVAL      R = 'INNER'
     C                   ENDMON
     C                   ON-ERROR
     C                   EVAL      R = 'OUTER'
     C                   ENDMON
     C     R             DSPLY
      * No error: the ON-ERROR does not run; LEAVE in a MONITOR ends the
      * loop around it after one pass: OK 1
     C                   EVAL      R = 'OK'
     C                   FOR       I = 1 TO 3
     C                   MONITOR
     C                   EVAL      A(I) = I
     C                   LEAVE
     C                   ON-ERROR
     C                   EVAL      R = 'KO'
     C                   ENDMON
     C                   ENDFOR
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * BADDEC: a division by zero
     C     BADDEC         BEGSR
     C                   EVAL      N = 1 / Z
     C                   ENDSR
