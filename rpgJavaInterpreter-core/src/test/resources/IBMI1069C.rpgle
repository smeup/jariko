      * jariko #1069: arrays of different size into a data structure
      * subfield and into %SUBARR, type A array subfields, integer and
      * binary arrays. Every line run on IBM i (V7R5, CCSID 280).
      * Elements the shorter operand does not reach stay as they are.
      * Run by: evaluation/Ibmi1069Test
      * RPG notes: fixed format; D lines declare, C lines are code. Each
      * case first refills the arrays. DSPLY is the output of elements
      * 1, 2 and 3, SETON LR ends the program.
     D MSG             S             52    VARYING
     D DS1             DS                  QUALIFIED
     D  N3                            3  0 DIM(3)
     D  F                             3A   DIM(3)
     D DS2             DS
     D  G                             3A   DIM(3)
     D  I3                            3I 0 DIM(3)
     D  B3                            4B 0 DIM(3)
     D N2              S              3  0 DIM(2)
     D C3              S              3  0 DIM(3)
     D S2              S              3    DIM(2)
     D T               S              3    INZ('a')
      * Q1: DS1.N3 = DS1.N3 + N2
      * gives 11|18|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      DS1.N3 = DS1.N3 + N2
     C                   EVAL      MSG = 'Q1 ' + %CHAR(DS1.N3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(DS1.N3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(DS1.N3(3)) + '|'
     C     MSG           DSPLY
      * Q2: DS1.N3 += N2
      * gives 11|18|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      DS1.N3 += N2
     C                   EVAL      MSG = 'Q2 ' + %CHAR(DS1.N3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(DS1.N3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(DS1.N3(3)) + '|'
     C     MSG           DSPLY
      * Q3: DS1.N3 = N2
      * gives 1|-2|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      DS1.N3 = N2
     C                   EVAL      MSG = 'Q3 ' + %CHAR(DS1.N3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(DS1.N3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(DS1.N3(3)) + '|'
     C     MSG           DSPLY
      * Q4: DS1.F = S2 + '.'
      * gives 1  |22 |z  |
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      DS1.F = S2 + '.'
     C                   EVAL      MSG = 'Q4 ' + DS1.F(1) + '|'
     C                   EVAL      MSG = MSG + DS1.F(2) + '|'
     C                   EVAL      MSG = MSG + DS1.F(3) + '|'
     C     MSG           DSPLY
      * Q5: DS1.F = S2
      * gives 1  |22 |z  |
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      DS1.F = S2
     C                   EVAL      MSG = 'Q5 ' + DS1.F(1) + '|'
     C                   EVAL      MSG = MSG + DS1.F(2) + '|'
     C                   EVAL      MSG = MSG + DS1.F(3) + '|'
     C     MSG           DSPLY
      * U1: %SUBARR(C3:1:3) = N2 + N2
      * gives 2|-4|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      %SUBARR(C3:1:3) = N2 + N2
     C                   EVAL      MSG = 'U1 ' + %CHAR(C3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(3)) + '|'
     C     MSG           DSPLY
      * U2: %SUBARR(C3:2) = N2 + N2
      * gives 10|2|-4|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      %SUBARR(C3:2) = N2 + N2
     C                   EVAL      MSG = 'U2 ' + %CHAR(C3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(3)) + '|'
     C     MSG           DSPLY
      * U3: %SUBARR(C3:1:3) = N2
      * gives 1|-2|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      %SUBARR(C3:1:3) = N2
     C                   EVAL      MSG = 'U3 ' + %CHAR(C3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(3)) + '|'
     C     MSG           DSPLY
      * A1: G = %TRIM(T) + 'w'
      * gives aw |aw |aw |
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      G = %TRIM(T) + 'w'
     C                   EVAL      MSG = 'A1 ' + G(1) + '|'
     C                   EVAL      MSG = MSG + G(2) + '|'
     C                   EVAL      MSG = MSG + G(3) + '|'
     C     MSG           DSPLY
      * A2: G = 'ab'
      * gives ab |ab |ab |
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      G = 'ab'
     C                   EVAL      MSG = 'A2 ' + G(1) + '|'
     C                   EVAL      MSG = MSG + G(2) + '|'
     C                   EVAL      MSG = MSG + G(3) + '|'
     C     MSG           DSPLY
      * A3: G = G + '.'
      * gives z  |z  |z  |
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      G = G + '.'
     C                   EVAL      MSG = 'A3 ' + G(1) + '|'
     C                   EVAL      MSG = MSG + G(2) + '|'
     C                   EVAL      MSG = MSG + G(3) + '|'
     C     MSG           DSPLY
      * A4: G = %CHAR(N2(2))
      * gives -2 |-2 |-2 |
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      G = %CHAR(N2(2))
     C                   EVAL      MSG = 'A4 ' + G(1) + '|'
     C                   EVAL      MSG = MSG + G(2) + '|'
     C                   EVAL      MSG = MSG + G(3) + '|'
     C     MSG           DSPLY
      * I1: I3 = I3 + N2
      * gives 11|18|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      I3 = I3 + N2
     C                   EVAL      MSG = 'I1 ' + %CHAR(I3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(I3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(I3(3)) + '|'
     C     MSG           DSPLY
      * I2: B3 = B3 + N2
      * gives 11|18|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      B3 = B3 + N2
     C                   EVAL      MSG = 'I2 ' + %CHAR(B3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(B3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(B3(3)) + '|'
     C     MSG           DSPLY
      * I3: C3 = N2 + C3
      * gives 11|18|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      C3 = N2 + C3
     C                   EVAL      MSG = 'I3 ' + %CHAR(C3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(C3(3)) + '|'
     C     MSG           DSPLY
      * I4: I3 += N2
      * gives 11|18|30|
     C                   EVAL      DS1.N3(1) = 10
     C                   EVAL      DS1.N3(2) = 20
     C                   EVAL      DS1.N3(3) = 30
     C                   EVAL      C3(1) = 10
     C                   EVAL      C3(2) = 20
     C                   EVAL      C3(3) = 30
     C                   EVAL      I3(1) = 10
     C                   EVAL      I3(2) = 20
     C                   EVAL      I3(3) = 30
     C                   EVAL      B3(1) = 10
     C                   EVAL      B3(2) = 20
     C                   EVAL      B3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = -2
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = 'z'
     C                   EVAL      G = 'z'
     C                   EVAL      I3 += N2
     C                   EVAL      MSG = 'I4 ' + %CHAR(I3(1)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(I3(2)) + '|'
     C                   EVAL      MSG = MSG + %CHAR(I3(3)) + '|'
     C     MSG           DSPLY
     C                   SETON                                        LR
