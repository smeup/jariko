      * Arithmetic on whole arrays, element by element (jariko #928)
     DA                S              3  0 DIM(3)
     DB                S              3  0 DIM(3)
     DC                S              3  0 DIM(2)
     DP                S              5  2 DIM(3)
     DR                S             40    VARYING
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A += 1
     C                   EVAL      R = 'C01-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A + 1
     C                   EVAL      R = 'C02-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = 1 + A
     C                   EVAL      R = 'C03-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = B - A
     C                   EVAL      R = 'C04-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = 10 - A
     C                   EVAL      R = 'C05-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A * 2
     C                   EVAL      R = 'C06-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A * B
     C                   EVAL      R = 'C07-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A -= B
     C                   EVAL      R = 'C08-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A *= B
     C                   EVAL      R = 'C09-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = B / 2
     C                   EVAL      R = 'C10-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      B /= 2
     C                   EVAL      R = 'C11-' + %CHAR(B(1))
     C                   EVAL      R = R + '-' + %CHAR(B(2))
     C                   EVAL      R = R + '-' + %CHAR(B(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A + C
     C                   EVAL      R = 'C12-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      C = A + B
     C                   EVAL      R = 'C13-' + %CHAR(C(1))
     C                   EVAL      R = R + '-' + %CHAR(C(2))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = C + 1
     C                   EVAL      R = 'C14-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      P = A / 4
     C                   EVAL      R = 'C15-' + %CHAR(P(1))
     C                   EVAL      R = R + '-' + %CHAR(P(2))
     C                   EVAL      R = R + '-' + %CHAR(P(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A + B * 2
     C                   EVAL      R = 'C16-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A + A(3)
     C                   EVAL      R = 'C17-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      A = A - B
     C                   EVAL      R = 'C18-' + %CHAR(A(1))
     C                   EVAL      R = R + '-' + %CHAR(A(2))
     C                   EVAL      R = R + '-' + %CHAR(A(3))
     C     R             DSPLY
     C                   EVAL      A(1) = 1
     C                   EVAL      A(2) = 2
     C                   EVAL      A(3) = 3
     C                   EVAL      B(1) = 4
     C                   EVAL      B(2) = 5
     C                   EVAL      B(3) = 6
     C                   EVAL      C(1) = 10
     C                   EVAL      C(2) = 20
     C                   EVAL      P(1) = 0.5
     C                   EVAL      P(2) = 1.25
     C                   EVAL      P(3) = 2.75
     C                   EVAL      P = P + A
     C                   EVAL      R = 'C19-' + %CHAR(P(1))
     C                   EVAL      R = R + '-' + %CHAR(P(2))
     C                   EVAL      R = R + '-' + %CHAR(P(3))
     C     R             DSPLY
     C                   SETON                                        LR
