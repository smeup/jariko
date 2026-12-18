      * Precedence of the unary minus (jariko #932)
     DN                S              3  0 INZ(5)
     DK                S              3  0 INZ(1)
     DK3               S              3  0 INZ(3)
     DM                S              3  0 INZ(-3)
     DD                S              7  2
     DR                S             40    VARYING
     C                   EVAL      D = -N + K
     C                   EVAL      R = 'C01-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -N * K3
     C                   EVAL      R = 'C02-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -N ** 2
     C                   EVAL      R = 'C03-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = - (N + K)
     C                   EVAL      R = 'C05-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = K - -N
     C                   EVAL      R = 'C06-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -N - K
     C                   EVAL      R = 'C07-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = N * -K
     C                   EVAL      R = 'C08-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -5 + K
     C                   EVAL      R = 'C09-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = +N - K
     C                   EVAL      R = 'C10-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -%ABS(N) + K
     C                   EVAL      R = 'C12-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -M + K
     C                   EVAL      R = 'C13-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -N ** 2 + 1
     C                   EVAL      R = 'C16-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -N * K3 + K
     C                   EVAL      R = 'C17-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      D = -N / 2
     C                   EVAL      R = 'C11-' + %CHAR(D)
     C     R             DSPLY
     C                   EVAL      R = 'C04-no'
     C                   IF        -N <= K
     C                   EVAL      R = 'C04-yes'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C14-no'
     C                   IF        -N < -K
     C                   EVAL      R = 'C14-yes'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'C15-no'
     C                   IF        -N + K > -5
     C                   EVAL      R = 'C15-yes'
     C                   ENDIF
     C     R             DSPLY
     C                   SETOFF                                       0102
     C                   EVAL      R = 'C18-no'
     C                   IF        NOT *IN01 AND *IN02
     C                   EVAL      R = 'C18-yes'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        01
     C                   EVAL      R = 'C19-no'
     C                   IF        NOT *IN02 OR *IN01 AND *IN02
     C                   EVAL      R = 'C19-yes'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
