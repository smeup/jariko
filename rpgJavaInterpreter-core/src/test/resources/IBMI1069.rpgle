      * jariko #1069: EVAL of a string expression into a whole array, and
      * string arrays in a sum. Every line run on IBM i (V7R5, CCSID 280).
      * Each line shows elements 1, 2 and 3 of the target.
      * += on a string array does not compile (RNF7421).
      * Run by: evaluation/Ibmi1069Test
      * RPG notes: fixed format; D lines declare, C lines are code. Each
      * case first refills the arrays A, AV and S2; the targets keep what
      * the earlier cases left. DSPLY is the output, SETON LR ends.
     D MSG             S             52    VARYING
     D B               S              5    DIM(3)
     D BV              S              5    VARYING DIM(3)
     D A               S              3    DIM(3)
     D AV              S              5    VARYING DIM(3)
     D S2              S              3    DIM(2)
     D T               S              5    INZ('a')
     D U               S              2    INZ('xy')
     D V               S              5    VARYING
     D N               S              3  0 INZ(7)
     D DS1             DS                  QUALIFIED
     D  F                             4    DIM(3)
     D N3              S              3  0 DIM(3)
     D N2              S              3  0 DIM(2)
     D NR              S              5  0 DIM(3)
      * S01: B = T + 'w'
      * gives [a    |a    |a    ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = T + 'w'
     C                   EVAL      MSG = 'S01 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S02: B = %TRIM(T) + 'w'
      * gives [aw   |aw   |aw   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIM(T) + 'w'
     C                   EVAL      MSG = 'S02 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S03: B = %TRIML(T) + 'w'
      * gives [a    |a    |a    ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIML(T) + 'w'
     C                   EVAL      MSG = 'S03 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S04: B = %TRIMR(T) + 'w'
      * gives [aw   |aw   |aw   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIMR(T) + 'w'
     C                   EVAL      MSG = 'S04 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S05: B = 'a' + 'b'
      * gives [ab   |ab   |ab   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = 'a' + 'b'
     C                   EVAL      MSG = 'S05 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S06: B = U + U + U
      * gives [xyxyx|xyxyx|xyxyx]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = U + U + U
     C                   EVAL      MSG = 'S06 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S07: BV = %TRIM(T) + 'w'
      * gives [aw|aw|aw]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      BV = %TRIM(T) + 'w'
     C                   EVAL      MSG = 'S07 [' + BV(1) + '|'
     C                   EVAL      MSG = MSG + BV(2) + '|'
     C                   EVAL      MSG = MSG + BV(3) + ']'
     C     MSG           DSPLY
      * S08: BV = T + 'w'
      * gives [a    |a    |a    ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      BV = T + 'w'
     C                   EVAL      MSG = 'S08 [' + BV(1) + '|'
     C                   EVAL      MSG = MSG + BV(2) + '|'
     C                   EVAL      MSG = MSG + BV(3) + ']'
     C     MSG           DSPLY
      * S09: B = %CHAR(N) + '.'
      * gives [7.   |7.   |7.   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %CHAR(N) + '.'
     C                   EVAL      MSG = 'S09 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S10: B = %SUBST(T:1:1) + 'w'
      * gives [aw   |aw   |aw   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %SUBST(T:1:1) + 'w'
     C                   EVAL      MSG = 'S10 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S11: DS1.F = %TRIM(T) + 'w'
      * gives [aw  |aw  |aw  ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      DS1.F = %TRIM(T) + 'w'
     C                   EVAL      MSG = 'S11 [' + DS1.F(1) + '|'
     C                   EVAL      MSG = MSG + DS1.F(2) + '|'
     C                   EVAL      MSG = MSG + DS1.F(3) + ']'
     C     MSG           DSPLY
      * S12: B = %TRIM(T)
      * gives [a    |a    |a    ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIM(T)
     C                   EVAL      MSG = 'S12 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S13: B = %TRIMR(' q ')
      * gives [ q   | q   | q   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIMR(' q ')
     C                   EVAL      MSG = 'S13 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S14: %SUBARR(B:2:1) = U + 'w'
      * gives [ q   |xyw  | q   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      %SUBARR(B:2:1) = U + 'w'
     C                   EVAL      MSG = 'S14 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * S15: B = (U + '-') + %TRIM(U)
      * gives [xy-xy|xy-xy|xy-xy]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = (U + '-') + %TRIM(U)
     C                   EVAL      MSG = 'S15 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R01: B = A + '.'
      * gives [a  . |bb . |ccc. ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = A + '.'
     C                   EVAL      MSG = 'R01 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R02: B = '.' + A
      * gives [.a   |.bb  |.ccc ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = '.' + A
     C                   EVAL      MSG = 'R02 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R03: A = A + '.'
      * gives [a  |bb |ccc]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      A = A + '.'
     C                   EVAL      MSG = 'R03 [' + A(1) + '|'
     C                   EVAL      MSG = MSG + A(2) + '|'
     C                   EVAL      MSG = MSG + A(3) + ']'
     C     MSG           DSPLY
      * R04: BV = AV + '.'
      * gives [a.|bb .|ccccc]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      BV = AV + '.'
     C                   EVAL      MSG = 'R04 [' + BV(1) + '|'
     C                   EVAL      MSG = MSG + BV(2) + '|'
     C                   EVAL      MSG = MSG + BV(3) + ']'
     C     MSG           DSPLY
      * R05: AV = AV + '.'
      * gives [a.|bb .|ccccc]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      AV = AV + '.'
     C                   EVAL      MSG = 'R05 [' + AV(1) + '|'
     C                   EVAL      MSG = MSG + AV(2) + '|'
     C                   EVAL      MSG = MSG + AV(3) + ']'
     C     MSG           DSPLY
      * R06: B = AV + U
      * gives [axy  |bb xy|ccccc]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = AV + U
     C                   EVAL      MSG = 'R06 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R07: B = %TRIM(T) + A
      * gives [aa   |abb  |accc ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIM(T) + A
     C                   EVAL      MSG = 'R07 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R08: B = A + %TRIM(U)
      * gives [a  xy|bb xy|cccxy]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = A + %TRIM(U)
     C                   EVAL      MSG = 'R08 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R09: B = A + '<' + '>'
      * gives [a  <>|bb <>|ccc<>]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = A + '<' + '>'
     C                   EVAL      MSG = 'R09 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R10: B = A + AV
      * gives [a  a |bb bb|ccccc]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = A + AV
     C                   EVAL      MSG = 'R10 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R11: B = %TRIM(T) + 'w'
      * gives [aw   |aw   |aw   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = %TRIM(T) + 'w'
     C                   EVAL      MSG = 'R11 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R12: B = A + S2
      * gives [a  1 |bb 22|aw   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = A + S2
     C                   EVAL      MSG = 'R12 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * R13: B = S2 + '.'
      * gives [1  . |22 . |aw   ]
     C                   EVAL      A(1) = 'a'
     C                   EVAL      A(2) = 'bb'
     C                   EVAL      A(3) = 'ccc'
     C                   EVAL      AV(1) = 'a'
     C                   EVAL      AV(2) = 'bb '
     C                   EVAL      AV(3) = 'ccccc'
     C                   EVAL      S2(1) = '1'
     C                   EVAL      S2(2) = '22'
     C                   EVAL      B = S2 + '.'
     C                   EVAL      MSG = 'R13 [' + B(1) + '|'
     C                   EVAL      MSG = MSG + B(2) + '|'
     C                   EVAL      MSG = MSG + B(3) + ']'
     C     MSG           DSPLY
      * N1-N3: numeric arrays of different size. Only the elements both
      * have are summed, the others of the target stay as they are:
      * N1 11/22/99, N2 11/22/99, N3 11/22/30
     C                   EVAL      N3(1) = 10
     C                   EVAL      N3(2) = 20
     C                   EVAL      N3(3) = 30
     C                   EVAL      N2(1) = 1
     C                   EVAL      N2(2) = 2
     C                   EVAL      NR = 99
     C                   EVAL      NR = N3 + N2
     C                   EVAL      MSG = 'N1 ' + %CHAR(NR(1)) + '/'
     C                   EVAL      MSG = MSG + %CHAR(NR(2)) + '/'
     C                   EVAL      MSG = MSG + %CHAR(NR(3))
     C     MSG           DSPLY
     C                   EVAL      NR = 99
     C                   EVAL      NR = N2 + N3
     C                   EVAL      MSG = 'N2 ' + %CHAR(NR(1)) + '/'
     C                   EVAL      MSG = MSG + %CHAR(NR(2)) + '/'
     C                   EVAL      MSG = MSG + %CHAR(NR(3))
     C     MSG           DSPLY
     C                   EVAL      N3 += N2
     C                   EVAL      MSG = 'N3 ' + %CHAR(N3(1)) + '/'
     C                   EVAL      MSG = MSG + %CHAR(N3(2)) + '/'
     C                   EVAL      MSG = MSG + %CHAR(N3(3))
     C     MSG           DSPLY
     C                   SETON                                        LR
