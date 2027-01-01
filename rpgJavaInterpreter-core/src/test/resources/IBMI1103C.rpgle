      * jariko #1103: figurative constants searched in sorted arrays, and a
      * multiple-occurrence data structure as the argument. Every line run on
      * IBM i (V7R5, CCSID 280): the index of %LOOKUP, LT, LE, GT and GE, 0
      * when none.
      * Run by: evaluation/Ibmi1103Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY is
      * the output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D N               S              5I 0
     D NA              S              5  0 DIM(3) ASCEND
     D ND              S              5  0 DIM(3) DESCEND
     D NB              S              2  0 DIM(3) ASCEND
     D ZA              S              3S 0 DIM(3) ASCEND
     D IA              S              3I 0 DIM(3) ASCEND
     D CA              S              3    DIM(4) ASCEND
     D KEY             DS                  OCCURS(2)
     D  K1                            1A
     C                   EVAL      NA(1) = -5
     C                   EVAL      NA(2) = 0
     C                   EVAL      NA(3) = 7
     C                   EVAL      ZA(1) = -5
     C                   EVAL      ZA(2) = 0
     C                   EVAL      ZA(3) = 7
     C                   EVAL      IA(1) = -5
     C                   EVAL      IA(2) = 0
     C                   EVAL      IA(3) = 7
     C                   EVAL      ND(1) = 7
     C                   EVAL      ND(2) = 0
     C                   EVAL      ND(3) = -5
     C                   EVAL      NB(1) = 0
     C                   EVAL      NB(2) = 10
     C                   EVAL      NB(3) = 99
     C                   EVAL      CA(1) = *BLANKS
     C                   EVAL      CA(2) = 'xxx'
     C                   EVAL      CA(3) = 'zzz'
     C                   EVAL      CA(4) = '000'
      * NA-Z: %LOOKUP(*ZEROS: NA)
      * LOOKUP, LT, LE, GT, GE give 2 1 2 3 2
     C                   EVAL      N = %LOOKUP(*ZEROS: NA)
     C                   EVAL      MSG = 'NA-Z ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-H: %LOOKUP(*HIVAL: NA)
      * LOOKUP, LT, LE, GT, GE give 0 3 3 0 0
     C                   EVAL      N = %LOOKUP(*HIVAL: NA)
     C                   EVAL      MSG = 'NA-H ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-L: %LOOKUP(*LOVAL: NA)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(*LOVAL: NA)
     C                   EVAL      MSG = 'NA-L ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-Z: %LOOKUP(*ZEROS: ND)
      * LOOKUP, LT, LE, GT, GE give 2 3 2 1 2
     C                   EVAL      N = %LOOKUP(*ZEROS: ND)
     C                   EVAL      MSG = 'ND-Z ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-H: %LOOKUP(*HIVAL: ND)
      * LOOKUP, LT, LE, GT, GE give 0 1 1 0 0
     C                   EVAL      N = %LOOKUP(*HIVAL: ND)
     C                   EVAL      MSG = 'ND-H ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-L: %LOOKUP(*LOVAL: ND)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 3 3
     C                   EVAL      N = %LOOKUP(*LOVAL: ND)
     C                   EVAL      MSG = 'ND-L ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ZA-Z: %LOOKUP(*ZEROS: ZA)
      * LOOKUP, LT, LE, GT, GE give 2 1 2 3 2
     C                   EVAL      N = %LOOKUP(*ZEROS: ZA)
     C                   EVAL      MSG = 'ZA-Z ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ZA-H: %LOOKUP(*HIVAL: ZA)
      * LOOKUP, LT, LE, GT, GE give 0 3 3 0 0
     C                   EVAL      N = %LOOKUP(*HIVAL: ZA)
     C                   EVAL      MSG = 'ZA-H ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ZA-L: %LOOKUP(*LOVAL: ZA)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(*LOVAL: ZA)
     C                   EVAL      MSG = 'ZA-L ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: ZA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * IA-Z: %LOOKUP(*ZEROS: IA)
      * LOOKUP, LT, LE, GT, GE give 2 1 2 3 2
     C                   EVAL      N = %LOOKUP(*ZEROS: IA)
     C                   EVAL      MSG = 'IA-Z ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * IA-H: %LOOKUP(*HIVAL: IA)
      * LOOKUP, LT, LE, GT, GE give 0 3 3 0 0
     C                   EVAL      N = %LOOKUP(*HIVAL: IA)
     C                   EVAL      MSG = 'IA-H ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * IA-L: %LOOKUP(*LOVAL: IA)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(*LOVAL: IA)
     C                   EVAL      MSG = 'IA-L ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: IA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NB-Z: %LOOKUP(*ZEROS: NB)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 2 1
     C                   EVAL      N = %LOOKUP(*ZEROS: NB)
     C                   EVAL      MSG = 'NB-Z ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NB-H: %LOOKUP(*HIVAL: NB)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 0 3
     C                   EVAL      N = %LOOKUP(*HIVAL: NB)
     C                   EVAL      MSG = 'NB-H ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NB-L: %LOOKUP(*LOVAL: NB)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(*LOVAL: NB)
     C                   EVAL      MSG = 'NB-L ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NB-9: %LOOKUP(*ALL'9': NB)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 0 3
     C                   EVAL      N = %LOOKUP(*ALL'9': NB)
     C                   EVAL      MSG = 'NB-9 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ALL'9': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ALL'9': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ALL'9': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ALL'9': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NB-1: %LOOKUP(*ALL'1': NB)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP(*ALL'1': NB)
     C                   EVAL      MSG = 'NB-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ALL'1': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ALL'1': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ALL'1': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ALL'1': NB)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * CA-B: %LOOKUP(*BLANKS: CA)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 2 1
     C                   EVAL      N = %LOOKUP(*BLANKS: CA)
     C                   EVAL      MSG = 'CA-B ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*BLANKS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*BLANKS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*BLANKS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*BLANKS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * CA-Z: %LOOKUP(*ZEROS: CA)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 0 4
     C                   EVAL      N = %LOOKUP(*ZEROS: CA)
     C                   EVAL      MSG = 'CA-Z ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * CA-X: %LOOKUP(*ALL'x': CA)
      * LOOKUP, LT, LE, GT, GE give 2 1 2 3 2
     C                   EVAL      N = %LOOKUP(*ALL'x': CA)
     C                   EVAL      MSG = 'CA-X ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ALL'x': CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ALL'x': CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ALL'x': CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ALL'x': CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * CA-H: %LOOKUP(*HIVAL: CA)
      * LOOKUP, LT, LE, GT, GE give 0 4 4 0 0
     C                   EVAL      N = %LOOKUP(*HIVAL: CA)
     C                   EVAL      MSG = 'CA-H ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * CA-L: %LOOKUP(*LOVAL: CA)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(*LOVAL: CA)
     C                   EVAL      MSG = 'CA-L ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      K1 = 'x'
      * O-1: %LOOKUP(KEY: CA)
      * LOOKUP, LT, LE, GT, GE give 0 1 1 2 2
     C                   EVAL      N = %LOOKUP(KEY: CA)
     C                   EVAL      MSG = 'O-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(KEY: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(KEY: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(KEY: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(KEY: CA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   SETON                                        LR
