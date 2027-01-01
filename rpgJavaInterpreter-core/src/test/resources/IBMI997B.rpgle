      * jariko #997: a subfield LIKE a numeric field, leading blanks in a zoned
      * field with decimals, and writes over elements holding no number. Run on
      * IBM i (V7R5).
      * Run by: evaluation/Ibmi997Test
      * RPG notes: fixed format; D lines declare, C lines are code. MOVE copies
      * characters from the right, MOVEA from the left of the array element on.
      * DSPLY is the output the test asserts on, SETON LR ends the program.
      * L1 to L3 give 12345, -7 and 42. B1 gives .05. W1 gives
      * 12   00001, W2 gives 777. W3 and P17 give ERR907.
     D A               S              5  0
     D DSL             DS
     D  F                                  LIKE(A)
     D  G                                  LIKE(A) DIM(2)
     D REC             DS
     D  S5                            5
     D  Z52                           5  2 OVERLAY(S5:1)
     D  Z5                            5  0 OVERLAY(S5:1)
     D ARR             DS
     D  SA                           10
     D  ZA                            5  0 DIM(2) OVERLAY(SA:1)
     D SRC             S              5  0 DIM(1) INZ(777)
     D S2              S              3  0 DIM(2) INZ(888)
     D REP             DS
     D  S3                            3
     D  P5                            5P 0 OVERLAY(S3:1)
     D N               S             10  0
     D N2              S             12  2
     D X               S             20
     D M               S             52
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      F = 12345
     C                   EVAL      X = %CHAR(F)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'L1 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      F = -7
     C                   EVAL      X = %CHAR(F)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'L2 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      G(2) = 42
     C                   EVAL      X = %CHAR(G(2))
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'L3 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      S5 = '    5'
     C                   EVAL      X = %CHAR(Z52)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'B1 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      SA = '12   34567'
     C                   EVAL      ZA(2) = 1
     C                   EVAL      X = SA
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'W1 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      SA = '12   34567'
     C                   MOVEA     SRC           ZA(2)
     C                   EVAL      X = %CHAR(ZA(2))
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'W2 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      SA = '12   34567'
     C                   MOVE      S2            ZA
     C                   EVAL      X = SA
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'W3 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   EVAL      S3 = 'A12'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = P5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'P17 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   SETON                                        LR
