      * Fixed-format comparisons (IFxx with ANDxx and ORxx lines, WHENxx),
      * which the native runtime evaluates without the old one.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 3 0 = a
      * 3-digit integer), C = code. "X IFEQ Y" is "if X = Y" (EQ, NE, GT,
      * GE, LT, LE); an ANDxx or ORxx line below adds a comparison to the
      * same IF. DO n / ENDDO = loop, ADD = addition, DSPLY = displayed
      * output (what the test checks), SETON LR = end.
     D I               S              3  0
     D N               S              3  0
     D M               S              3  0
     D K               S              3  0
      * For I from 1 to 6, counts in N the I where (I > 2 and I < 5) or
      * I = 6: 3, 4 and 6, so N = 3
     C                   DO        6             I
     C     I             IFGT      2
     C     I             ANDLT     5
     C     I             OREQ      6
     C                   ADD       1             N
     C                   ENDIF
     C                   ENDDO
     C     N             DSPLY
      * Counts in M the I (1 to 6) different from 3 with I <= 4, or I
      * greater than or equal to 6: 1, 2, 4 and 6, so M = 4
     C                   DO        6             I
     C     I             IFNE      3
     C     I             ANDLE     4
     C     I             ORGE      6
     C                   ADD       1             M
     C                   ENDIF
     C                   ENDDO
     C     M             DSPLY
      * SELECT with WHENxx: for I from 1 to 6, adds 10 when I < 3, 100
      * when I = 3 or I = 5, 1 otherwise: 10+10+100+1+100+1, so K = 222
     C                   DO        6             I
     C                   SELECT
     C     I             WHENLT    3
     C                   ADD       10            K
     C     I             WHENEQ    3
     C     I             OREQ      5
     C                   ADD       100           K
     C                   OTHER
     C                   ADD       1             K
     C                   ENDSL
     C                   ENDDO
     C     K             DSPLY
     C                   SETON                                        LR
