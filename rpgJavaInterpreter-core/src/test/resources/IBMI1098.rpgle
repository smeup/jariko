      * jariko #1098: factor 2 of ENDDO, or of the END that closes a DO, is
      * the increment of the index
      * Every line run on IBM i (V7R5, CCSID 280)
      * Run by: evaluation/Ibmi1098Test
      * RPG notes: "1 DO 9 K" ... "ENDDO 2" is a loop from 1 to 9 on K by 2;
      * factor 1 is the start (blank = 1), factor 2 of DO the limit (blank =
      * 1), K may be left out. MONITOR ... ON-ERROR ... ENDMON catches an
      * error. DSPLY is the output the test asserts on.
      * Each case prints its id, the number of passes (CNT, a guard LEAVEs
      * the loop when it does not end) and the index or the other fields.
     DMSG              S             52    VARYING
     D P50             S              5P 0
     D K               S              5P 0
     D N               S              5P 0
     D L               S              5P 0
     D CNT             S              5P 0
     D KZ              S              5S 0
     D KI              S             10I 0
     D KU              S              5U 0
     D KB              S              4B 0
     D KD              S              5P 2
     D NZ              S              3S 0
     D NI              S             10I 0
     D NU              S              5U 0
     D NB              S              4B 0
     D ND              S              3P 1
     D K1              S              1P 0
     D K2              S              2S 0
     D NA              S              3P 0 DIM(3)
      * Increment as a literal, a field or with END
      * Passes and final K: K is the first value past the limit, or the
      * start when the loop does not run (A8).
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     2
     C                   EVAL      MSG = 'A1 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      N = 4
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     N
     C                   EVAL      MSG = 'A2 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   END       3
     C                   EVAL      MSG = 'A3 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     2             DO        10            K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     3
     C                   EVAL      MSG = 'A4 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG = 'A5 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     1
     C                   EVAL      MSG = 'A6 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     20
     C                   EVAL      MSG = 'A7 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     10            DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     2
     C                   EVAL      MSG = 'A8 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C                   DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     4
     C                   EVAL      MSG = 'A9 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
      * DO without an index field
      * Only the passes: B1 1, B2 5, B3 3, B4 2.
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO                      K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     1
     C                   EVAL      MSG = 'B1 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     2
     C                   EVAL      MSG = 'B2 [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
     C                   EVAL      N = 4
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     N
     C                   EVAL      MSG = 'B3 [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C                   DO        3
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   END       2
     C                   EVAL      MSG = 'B4 [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
      * Types of the index and of the increment
      * Same rule whatever the type: passes and final K.
     C                   EVAL      NZ = 2
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             KZ
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     NZ
     C                   EVAL      MSG = 'C1 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KZ) + ']'
     C     MSG           DSPLY
     C                   EVAL      NI = 3
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             KI
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     NI
     C                   EVAL      MSG = 'C2 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KI) + ']'
     C     MSG           DSPLY
     C                   EVAL      NU = 4
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             KU
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     NU
     C                   EVAL      MSG = 'C3 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KU) + ']'
     C     MSG           DSPLY
     C                   EVAL      NB = 5
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             KB
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     NB
     C                   EVAL      MSG = 'C4 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KB) + ']'
     C     MSG           DSPLY
     C                   EVAL      NA(2) = 4
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     NA(2)
     C                   EVAL      MSG = 'C7 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
      * Zero and negative increments
      * The test stays index <= limit: with 0 or a negative increment the
      * guard ends the loop (D2, D4, D6); D5 is an error, as KU cannot go
      * below 0; D3 does not run.
     C                   MONITOR
     C                   EVAL      N = 0
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 5
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     N
     C                   EVAL      MSG = 'D2 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D2 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     5             DO        1             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 20
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     -1
     C                   EVAL      MSG = 'D3 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D3 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = -2
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        5             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 5
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     N
     C                   EVAL      MSG = 'D4 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D4 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = -1
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        5             KU
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 8
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     N
     C                   EVAL      MSG = 'D5 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KU) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D5 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KU) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = -2
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        5
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 5
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     N
     C                   EVAL      MSG = 'D6 [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D6 ERR [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
     C                   ENDMON
      * Fields changed inside the loop
      * Increment, limit and index are read again at each pass.
     C                   EVAL      N = 1
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        20            K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      N = N + 1
     C                   ENDDO     N
     C                   EVAL      MSG = 'E1 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      K = K + 1
     C                   ENDDO     2
     C                   EVAL      MSG = 'E2 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      L = 9
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        L             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      L = L - 1
     C                   ENDDO     2
     C                   EVAL      MSG = 'E3 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ' ' + %CHAR(L) + ']'
     C     MSG           DSPLY
     C                   EVAL      L = 20
     C                   EVAL      N = 1
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        L
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      N = N + 1
     C                   ENDDO     N
     C                   EVAL      MSG = 'E4 [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
     C                   EVAL      N = 1
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     N             DO        9
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      N = N + 5
     C                   ENDDO     2
     C                   EVAL      MSG = 'E5 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(N) + ']'
     C     MSG           DSPLY
     C                   EVAL      L = 9
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        L
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      L = L - 1
     C                   ENDDO     2
     C                   EVAL      MSG = 'E6 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(L) + ']'
     C     MSG           DSPLY
      * ITER and LEAVE
      * ITER adds the increment (F1, F3), LEAVE leaves K as it is (F2).
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ITER
     C                   ENDDO     3
     C                   EVAL      MSG = 'F1 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   IF        K = 4
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     3
     C                   EVAL      MSG = 'F2 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K) + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 50
     C                   LEAVE
     C                   ENDIF
     C                   ITER
     C                   ENDDO     3
     C                   EVAL      MSG = 'F3 [' + %CHAR(CNT)
     C                             + ']'
     C     MSG           DSPLY
      * An index that cannot hold index + increment
      * Zoned, packed and binary drop the high-order digits and the loop
      * goes on until the guard (G1, G2, G4-G6); unsigned is an error (G3).
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        9             K1
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 8
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     4
     C                   EVAL      MSG = 'G1 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K1) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'G1 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K1) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     90            DO        99            K2
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 8
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     7
     C                   EVAL      MSG = 'G2 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K2) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'G2 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K2) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     65530         DO        65535         KU
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 8
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     4
     C                   EVAL      MSG = 'G3 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KU) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'G3 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KU) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        5             K1
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 6
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     -4
     C                   EVAL      MSG = 'G4 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K1) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'G4 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K1) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     1             DO        5             K2
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 6
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     -40
     C                   EVAL      MSG = 'G5 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K2) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'G5 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(K2) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P50 = 0
     C                   EVAL      CNT = 0
     C     9990          DO        9999          KB
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT > 6
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO     7
     C                   EVAL      MSG = 'G6 [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KB) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'G6 ERR [' + %CHAR(CNT)
     C                              + ' ' + %CHAR(KB) + ']'
     C     MSG           DSPLY
     C                   ENDMON
     C                   SETON                                            LR
