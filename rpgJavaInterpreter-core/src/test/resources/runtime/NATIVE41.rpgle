      * SETON/SETOFF, DOUxx, CASxx and LEAVESR, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations, C = code. SETON/SETOFF 102030 =
      * indicators 10, 20 and 30 on/off (columns 71-76); a number in
      * columns 10-11 runs a line only while that indicator is on (N10 =
      * while it is off). A DOUxx B = loop until A xx B (EQ, NE, GT, GE,
      * LT, LE), tested after the body; ENDDO closes it, LEAVE exits it.
      * A CASxx B SR = run subroutine SR if A xx B; the first that holds
      * runs, CAS without a comparison runs when none does; ENDCS closes
      * them. EXSR/BEGSR/ENDSR = subroutine, LEAVESR = leave it. EVAL =
      * assignment, + of strings joins them, %CHAR = number as text, DSPLY
      * = displayed output (what the test checks), SETON LR = end.
     DN                S              5  0
     DK                S              5  0
     DR                S             40    VARYING
      * SETON and SETOFF: 10 and 30 on, 20 off: 10-30
     C                   SETON                                        102030
     C                   SETOFF                                       20
     C                   EVAL      R = ''
     C   10              EVAL      R = R + '10'
     C   20              EVAL      R = R + '20'
     C   30              EVAL      R = R + '-30'
     C     R             DSPLY
      * DOUEQ runs until N = 5: 5; DOUGT until N > 7 from 5: 8; DOULE
      * until N <= 3, counting down from 8: 3; DOUNE runs once even when
      * N is already 3, then stops: 4; LEAVE at K = 2: 2
     C                   EVAL      N = 0
     C     N             DOUEQ     5
     C                   EVAL      N = N + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(N)
     C     N             DOUGT     7
     C                   EVAL      N = N + 1
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     N             DOULE     3
     C                   EVAL      N = N - 1
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     N             DOUNE     3
     C                   EVAL      N = N + 1
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   EVAL      K = 0
     C     K             DOUEQ     9
     C                   EVAL      K = K + 1
     C                   IF        K = 2
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(K)
     C     R             DSPLY
      * CASxx for N = 1 to 4: 1 runs SR1 (A), 2 SR2 (B), 3 and 4 none
      * of those, so CAS runs SRX (X): ABXX
     C                   EVAL      R = ''
     C                   FOR       N = 1 TO 4
     C     N             CASEQ     1             SR1
     C     N             CASEQ     2             SR2
     C                   CAS                     SRX
     C                   ENDCS
     C                   ENDFOR
     C     R             DSPLY
      * LEAVESR in a loop of a subroutine: it stops at K = 3, so the line
      * after the loop does not run: 3
     C                   EXSR      SRLEAVE
     C                   EVAL      R = %CHAR(K)
     C     R             DSPLY
     C                   SETON                                        LR
     C     SR1           BEGSR
     C                   EVAL      R = R + 'A'
     C                   ENDSR
     C     SR2           BEGSR
     C                   EVAL      R = R + 'B'
     C                   ENDSR
     C     SRX           BEGSR
     C                   EVAL      R = R + 'X'
     C                   ENDSR
     C     SRLEAVE       BEGSR
     C                   FOR       K = 1 TO 9
     C                   IF        K = 3
     C                   LEAVESR
     C                   ENDIF
     C                   ENDFOR
     C                   EVAL      K = 99
     C                   ENDSR
