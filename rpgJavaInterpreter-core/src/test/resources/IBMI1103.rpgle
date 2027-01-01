      * jariko #1103, #1021: %LOOKUP and %LOOKUPxx on sorted arrays. Every
      * line run on IBM i (V7R5, CCSID 280): the index of %LOOKUP, LT, LE,
      * GT and GE (U3, not sorted: %LOOKUP only), 0 when none. A shorter or
      * longer argument is compared as if padded with blanks; LE and GE give
      * the first of several equal elements.
      * Run by: evaluation/Ibmi1103Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY
      * is the output, SETON LR ends the program.
     D MSG             S             52    VARYING
     D N               S              5I 0
     D S3              S              3    DIM(6) ASCEND
     D T3              S              3    DIM(6) DESCEND
     D V5              S              5    VARYING DIM(6) ASCEND
     D W5              S              5    VARYING DIM(6) DESCEND
     D NA              S              5  0 DIM(6) ASCEND
     D ND              S              5  0 DIM(6) DESCEND
     D U3              S              3    DIM(6)
     D E1              S              1    DIM(3) ASCEND
     D E2              S              1    DIM(3) DESCEND
     D DS1             DS
     D  F                             3A   DIM(6) ASCEND
     D VA              S              5    VARYING
     C                   EVAL      S3(1) = 'b'
     C                   EVAL      F(1) = 'b'
     C                   EVAL      U3(1) = 'b'
     C                   EVAL      S3(2) = 'b'
     C                   EVAL      F(2) = 'b'
     C                   EVAL      U3(2) = 'b'
     C                   EVAL      S3(3) = 'd'
     C                   EVAL      F(3) = 'd'
     C                   EVAL      U3(3) = 'd'
     C                   EVAL      S3(4) = 'f'
     C                   EVAL      F(4) = 'f'
     C                   EVAL      U3(4) = 'f'
     C                   EVAL      S3(5) = 'f'
     C                   EVAL      F(5) = 'f'
     C                   EVAL      U3(5) = 'f'
     C                   EVAL      S3(6) = 'h'
     C                   EVAL      F(6) = 'h'
     C                   EVAL      U3(6) = 'h'
     C                   EVAL      T3(1) = 'h'
     C                   EVAL      T3(2) = 'f'
     C                   EVAL      T3(3) = 'f'
     C                   EVAL      T3(4) = 'd'
     C                   EVAL      T3(5) = 'b'
     C                   EVAL      T3(6) = 'b'
     C                   EVAL      V5(1) = 'b'
     C                   EVAL      V5(2) = 'b '
     C                   EVAL      V5(3) = 'd'
     C                   EVAL      V5(4) = 'f'
     C                   EVAL      V5(5) = 'f '
     C                   EVAL      V5(6) = 'h'
     C                   EVAL      W5(1) = 'h'
     C                   EVAL      W5(2) = 'f '
     C                   EVAL      W5(3) = 'f'
     C                   EVAL      W5(4) = 'd'
     C                   EVAL      W5(5) = 'b '
     C                   EVAL      W5(6) = 'b'
     C                   EVAL      NA(1) = 10
     C                   EVAL      ND(6) = 10
     C                   EVAL      NA(2) = 10
     C                   EVAL      ND(5) = 10
     C                   EVAL      NA(3) = 20
     C                   EVAL      ND(4) = 20
     C                   EVAL      NA(4) = 20
     C                   EVAL      ND(3) = 20
     C                   EVAL      NA(5) = 30
     C                   EVAL      ND(2) = 30
     C                   EVAL      NA(6) = 30
     C                   EVAL      ND(1) = 30
     C                   EVAL      E1(1) = 'a'
     C                   EVAL      E2(3) = 'a'
     C                   EVAL      E1(2) = 'B'
     C                   EVAL      E2(2) = 'B'
     C                   EVAL      E1(3) = '1'
     C                   EVAL      E2(1) = '1'
      * S3-1: %LOOKUP('a': S3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP('a': S3)
     C                   EVAL      MSG = 'S3-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('a': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('a': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('a': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('a': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-2: %LOOKUP('b': S3)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 3 1
     C                   EVAL      N = %LOOKUP('b': S3)
     C                   EVAL      MSG = 'S3-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-3: %LOOKUP('c': S3)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP('c': S3)
     C                   EVAL      MSG = 'S3-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('c': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('c': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('c': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('c': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-4: %LOOKUP('d': S3)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 4 3
     C                   EVAL      N = %LOOKUP('d': S3)
     C                   EVAL      MSG = 'S3-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('d': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('d': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('d': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('d': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-5: %LOOKUP('f': S3)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP('f': S3)
     C                   EVAL      MSG = 'S3-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-6: %LOOKUP('h': S3)
      * LOOKUP, LT, LE, GT, GE give 6 5 6 0 6
     C                   EVAL      N = %LOOKUP('h': S3)
     C                   EVAL      MSG = 'S3-6 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('h': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('h': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('h': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('h': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-7: %LOOKUP('j': S3)
      * LOOKUP, LT, LE, GT, GE give 0 6 6 0 0
     C                   EVAL      N = %LOOKUP('j': S3)
     C                   EVAL      MSG = 'S3-7 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('j': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('j': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('j': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('j': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-8: %LOOKUP('bx': S3)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP('bx': S3)
     C                   EVAL      MSG = 'S3-8 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('bx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('bx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('bx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('bx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-9: %LOOKUP('f  ': S3)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP('f  ': S3)
     C                   EVAL      MSG = 'S3-9 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f  ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f  ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f  ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f  ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-10: %LOOKUP('fxxxx': S3)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 6 6
     C                   EVAL      N = %LOOKUP('fxxxx': S3)
     C                   EVAL      MSG = 'S3-10 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('fxxxx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('fxxxx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('fxxxx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('fxxxx': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * S3-11: %LOOKUP(' ': S3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(' ': S3)
     C                   EVAL      MSG = 'S3-11 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(' ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(' ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(' ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(' ': S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = ''
      * S3-e: %LOOKUP(VA: S3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(VA: S3)
     C                   EVAL      MSG = 'S3-e ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = 'f '
      * S3-v: %LOOKUP(VA: S3)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP(VA: S3)
     C                   EVAL      MSG = 'S3-v ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-1: %LOOKUP('a': T3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP('a': T3)
     C                   EVAL      MSG = 'T3-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('a': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('a': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('a': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('a': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-2: %LOOKUP('b': T3)
      * LOOKUP, LT, LE, GT, GE give 5 0 5 4 5
     C                   EVAL      N = %LOOKUP('b': T3)
     C                   EVAL      MSG = 'T3-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-3: %LOOKUP('c': T3)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 4 4
     C                   EVAL      N = %LOOKUP('c': T3)
     C                   EVAL      MSG = 'T3-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('c': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('c': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('c': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('c': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-4: %LOOKUP('d': T3)
      * LOOKUP, LT, LE, GT, GE give 4 5 4 3 4
     C                   EVAL      N = %LOOKUP('d': T3)
     C                   EVAL      MSG = 'T3-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('d': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('d': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('d': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('d': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-5: %LOOKUP('f': T3)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 1 2
     C                   EVAL      N = %LOOKUP('f': T3)
     C                   EVAL      MSG = 'T3-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-6: %LOOKUP('h': T3)
      * LOOKUP, LT, LE, GT, GE give 1 2 1 0 1
     C                   EVAL      N = %LOOKUP('h': T3)
     C                   EVAL      MSG = 'T3-6 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('h': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('h': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('h': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('h': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-7: %LOOKUP('j': T3)
      * LOOKUP, LT, LE, GT, GE give 0 1 1 0 0
     C                   EVAL      N = %LOOKUP('j': T3)
     C                   EVAL      MSG = 'T3-7 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('j': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('j': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('j': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('j': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-8: %LOOKUP('bx': T3)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 4 4
     C                   EVAL      N = %LOOKUP('bx': T3)
     C                   EVAL      MSG = 'T3-8 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('bx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('bx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('bx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('bx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-9: %LOOKUP('f  ': T3)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 1 2
     C                   EVAL      N = %LOOKUP('f  ': T3)
     C                   EVAL      MSG = 'T3-9 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f  ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f  ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f  ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f  ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-10: %LOOKUP('fxxxx': T3)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 1 1
     C                   EVAL      N = %LOOKUP('fxxxx': T3)
     C                   EVAL      MSG = 'T3-10 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('fxxxx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('fxxxx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('fxxxx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('fxxxx': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * T3-11: %LOOKUP(' ': T3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP(' ': T3)
     C                   EVAL      MSG = 'T3-11 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(' ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(' ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(' ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(' ': T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = ''
      * T3-e: %LOOKUP(VA: T3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP(VA: T3)
     C                   EVAL      MSG = 'T3-e ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = 'f '
      * T3-v: %LOOKUP(VA: T3)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 1 2
     C                   EVAL      N = %LOOKUP(VA: T3)
     C                   EVAL      MSG = 'T3-v ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: T3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-1: %LOOKUP('a': V5)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP('a': V5)
     C                   EVAL      MSG = 'V5-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('a': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('a': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('a': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('a': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-2: %LOOKUP('b': V5)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 3 1
     C                   EVAL      N = %LOOKUP('b': V5)
     C                   EVAL      MSG = 'V5-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-3: %LOOKUP('c': V5)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP('c': V5)
     C                   EVAL      MSG = 'V5-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('c': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('c': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('c': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('c': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-4: %LOOKUP('d': V5)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 4 3
     C                   EVAL      N = %LOOKUP('d': V5)
     C                   EVAL      MSG = 'V5-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('d': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('d': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('d': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('d': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-5: %LOOKUP('f': V5)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP('f': V5)
     C                   EVAL      MSG = 'V5-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-6: %LOOKUP('h': V5)
      * LOOKUP, LT, LE, GT, GE give 6 5 6 0 6
     C                   EVAL      N = %LOOKUP('h': V5)
     C                   EVAL      MSG = 'V5-6 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('h': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('h': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('h': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('h': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-7: %LOOKUP('j': V5)
      * LOOKUP, LT, LE, GT, GE give 0 6 6 0 0
     C                   EVAL      N = %LOOKUP('j': V5)
     C                   EVAL      MSG = 'V5-7 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('j': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('j': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('j': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('j': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-8: %LOOKUP('bx': V5)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP('bx': V5)
     C                   EVAL      MSG = 'V5-8 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('bx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('bx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('bx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('bx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-9: %LOOKUP('f  ': V5)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP('f  ': V5)
     C                   EVAL      MSG = 'V5-9 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f  ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f  ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f  ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f  ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-10: %LOOKUP('fxxxx': V5)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 6 6
     C                   EVAL      N = %LOOKUP('fxxxx': V5)
     C                   EVAL      MSG = 'V5-10 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('fxxxx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('fxxxx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('fxxxx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('fxxxx': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * V5-11: %LOOKUP(' ': V5)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(' ': V5)
     C                   EVAL      MSG = 'V5-11 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(' ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(' ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(' ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(' ': V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = ''
      * V5-e: %LOOKUP(VA: V5)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(VA: V5)
     C                   EVAL      MSG = 'V5-e ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = 'f '
      * V5-v: %LOOKUP(VA: V5)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP(VA: V5)
     C                   EVAL      MSG = 'V5-v ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: V5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-1: %LOOKUP('a': W5)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP('a': W5)
     C                   EVAL      MSG = 'W5-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('a': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('a': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('a': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('a': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-2: %LOOKUP('b': W5)
      * LOOKUP, LT, LE, GT, GE give 5 0 5 4 5
     C                   EVAL      N = %LOOKUP('b': W5)
     C                   EVAL      MSG = 'W5-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-3: %LOOKUP('c': W5)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 4 4
     C                   EVAL      N = %LOOKUP('c': W5)
     C                   EVAL      MSG = 'W5-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('c': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('c': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('c': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('c': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-4: %LOOKUP('d': W5)
      * LOOKUP, LT, LE, GT, GE give 4 5 4 3 4
     C                   EVAL      N = %LOOKUP('d': W5)
     C                   EVAL      MSG = 'W5-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('d': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('d': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('d': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('d': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-5: %LOOKUP('f': W5)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 1 2
     C                   EVAL      N = %LOOKUP('f': W5)
     C                   EVAL      MSG = 'W5-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-6: %LOOKUP('h': W5)
      * LOOKUP, LT, LE, GT, GE give 1 2 1 0 1
     C                   EVAL      N = %LOOKUP('h': W5)
     C                   EVAL      MSG = 'W5-6 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('h': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('h': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('h': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('h': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-7: %LOOKUP('j': W5)
      * LOOKUP, LT, LE, GT, GE give 0 1 1 0 0
     C                   EVAL      N = %LOOKUP('j': W5)
     C                   EVAL      MSG = 'W5-7 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('j': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('j': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('j': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('j': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-8: %LOOKUP('bx': W5)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 4 4
     C                   EVAL      N = %LOOKUP('bx': W5)
     C                   EVAL      MSG = 'W5-8 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('bx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('bx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('bx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('bx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-9: %LOOKUP('f  ': W5)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 1 2
     C                   EVAL      N = %LOOKUP('f  ': W5)
     C                   EVAL      MSG = 'W5-9 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f  ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f  ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f  ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f  ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-10: %LOOKUP('fxxxx': W5)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 1 1
     C                   EVAL      N = %LOOKUP('fxxxx': W5)
     C                   EVAL      MSG = 'W5-10 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('fxxxx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('fxxxx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('fxxxx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('fxxxx': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * W5-11: %LOOKUP(' ': W5)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP(' ': W5)
     C                   EVAL      MSG = 'W5-11 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(' ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(' ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(' ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(' ': W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = ''
      * W5-e: %LOOKUP(VA: W5)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP(VA: W5)
     C                   EVAL      MSG = 'W5-e ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      VA = 'f '
      * W5-v: %LOOKUP(VA: W5)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 1 2
     C                   EVAL      N = %LOOKUP(VA: W5)
     C                   EVAL      MSG = 'W5-v ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(VA: W5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-10: %LOOKUP(10: NA)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 3 1
     C                   EVAL      N = %LOOKUP(10: NA)
     C                   EVAL      MSG = 'NA-10 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(10: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(10: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(10: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(10: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-20: %LOOKUP(20: NA)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 5 3
     C                   EVAL      N = %LOOKUP(20: NA)
     C                   EVAL      MSG = 'NA-20 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(20: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(20: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(20: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(20: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-25: %LOOKUP(25: NA)
      * LOOKUP, LT, LE, GT, GE give 0 4 4 5 5
     C                   EVAL      N = %LOOKUP(25: NA)
     C                   EVAL      MSG = 'NA-25 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(25: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(25: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(25: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(25: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-30: %LOOKUP(30: NA)
      * LOOKUP, LT, LE, GT, GE give 5 4 5 0 5
     C                   EVAL      N = %LOOKUP(30: NA)
     C                   EVAL      MSG = 'NA-30 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(30: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(30: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(30: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(30: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-5: %LOOKUP(5: NA)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 1 1
     C                   EVAL      N = %LOOKUP(5: NA)
     C                   EVAL      MSG = 'NA-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(5: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(5: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(5: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(5: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * NA-40: %LOOKUP(40: NA)
      * LOOKUP, LT, LE, GT, GE give 0 6 6 0 0
     C                   EVAL      N = %LOOKUP(40: NA)
     C                   EVAL      MSG = 'NA-40 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(40: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(40: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(40: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(40: NA)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-10: %LOOKUP(10: ND)
      * LOOKUP, LT, LE, GT, GE give 5 0 5 4 5
     C                   EVAL      N = %LOOKUP(10: ND)
     C                   EVAL      MSG = 'ND-10 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(10: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(10: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(10: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(10: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-20: %LOOKUP(20: ND)
      * LOOKUP, LT, LE, GT, GE give 3 5 3 2 3
     C                   EVAL      N = %LOOKUP(20: ND)
     C                   EVAL      MSG = 'ND-20 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(20: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(20: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(20: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(20: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-25: %LOOKUP(25: ND)
      * LOOKUP, LT, LE, GT, GE give 0 3 3 2 2
     C                   EVAL      N = %LOOKUP(25: ND)
     C                   EVAL      MSG = 'ND-25 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(25: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(25: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(25: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(25: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-30: %LOOKUP(30: ND)
      * LOOKUP, LT, LE, GT, GE give 1 3 1 0 1
     C                   EVAL      N = %LOOKUP(30: ND)
     C                   EVAL      MSG = 'ND-30 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(30: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(30: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(30: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(30: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-5: %LOOKUP(5: ND)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 6 6
     C                   EVAL      N = %LOOKUP(5: ND)
     C                   EVAL      MSG = 'ND-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(5: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(5: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(5: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(5: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * ND-40: %LOOKUP(40: ND)
      * LOOKUP, LT, LE, GT, GE give 0 1 1 0 0
     C                   EVAL      N = %LOOKUP(40: ND)
     C                   EVAL      MSG = 'ND-40 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(40: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(40: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(40: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(40: ND)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * F-1: %LOOKUP('b': F)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 3 1
     C                   EVAL      N = %LOOKUP('b': F)
     C                   EVAL      MSG = 'F-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * F-2: %LOOKUP('f': F)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP('f': F)
     C                   EVAL      MSG = 'F-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * F-3: %LOOKUP('c': F)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP('c': F)
     C                   EVAL      MSG = 'F-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('c': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('c': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('c': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('c': F)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * U3-1: %LOOKUP('b': U3)
      * LOOKUP, LT, LE, GT, GE give 1
     C                   EVAL      N = %LOOKUP('b': U3)
     C                   EVAL      MSG = 'U3-1 ' + %CHAR(N)
     C     MSG           DSPLY
      * U3-2: %LOOKUP('f': U3)
      * LOOKUP, LT, LE, GT, GE give 4
     C                   EVAL      N = %LOOKUP('f': U3)
     C                   EVAL      MSG = 'U3-2 ' + %CHAR(N)
     C     MSG           DSPLY
      * U3-3: %LOOKUP('f  ': U3)
      * LOOKUP, LT, LE, GT, GE give 4
     C                   EVAL      N = %LOOKUP('f  ': U3)
     C                   EVAL      MSG = 'U3-3 ' + %CHAR(N)
     C     MSG           DSPLY
      * U3-4: %LOOKUP('fxxxx': U3)
      * LOOKUP, LT, LE, GT, GE give 0
     C                   EVAL      N = %LOOKUP('fxxxx': U3)
     C                   EVAL      MSG = 'U3-4 ' + %CHAR(N)
     C     MSG           DSPLY
      * E1-1: %LOOKUP('a': E1)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 2 1
     C                   EVAL      N = %LOOKUP('a': E1)
     C                   EVAL      MSG = 'E1-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('a': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('a': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('a': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('a': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E1-2: %LOOKUP('B': E1)
      * LOOKUP, LT, LE, GT, GE give 2 1 2 3 2
     C                   EVAL      N = %LOOKUP('B': E1)
     C                   EVAL      MSG = 'E1-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('B': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('B': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('B': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('B': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E1-3: %LOOKUP('1': E1)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 0 3
     C                   EVAL      N = %LOOKUP('1': E1)
     C                   EVAL      MSG = 'E1-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('1': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('1': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('1': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('1': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E1-4: %LOOKUP('A': E1)
      * LOOKUP, LT, LE, GT, GE give 0 1 1 2 2
     C                   EVAL      N = %LOOKUP('A': E1)
     C                   EVAL      MSG = 'E1-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('A': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('A': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('A': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('A': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E1-5: %LOOKUP('0': E1)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP('0': E1)
     C                   EVAL      MSG = 'E1-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('0': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('0': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('0': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('0': E1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E2-1: %LOOKUP('a': E2)
      * LOOKUP, LT, LE, GT, GE give 3 0 3 2 3
     C                   EVAL      N = %LOOKUP('a': E2)
     C                   EVAL      MSG = 'E2-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('a': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('a': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('a': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('a': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E2-2: %LOOKUP('B': E2)
      * LOOKUP, LT, LE, GT, GE give 2 3 2 1 2
     C                   EVAL      N = %LOOKUP('B': E2)
     C                   EVAL      MSG = 'E2-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('B': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('B': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('B': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('B': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E2-3: %LOOKUP('1': E2)
      * LOOKUP, LT, LE, GT, GE give 1 2 1 0 1
     C                   EVAL      N = %LOOKUP('1': E2)
     C                   EVAL      MSG = 'E2-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('1': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('1': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('1': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('1': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E2-4: %LOOKUP('A': E2)
      * LOOKUP, LT, LE, GT, GE give 0 3 3 2 2
     C                   EVAL      N = %LOOKUP('A': E2)
     C                   EVAL      MSG = 'E2-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('A': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('A': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('A': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('A': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * E2-5: %LOOKUP('0': E2)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 1 1
     C                   EVAL      N = %LOOKUP('0': E2)
     C                   EVAL      MSG = 'E2-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('0': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('0': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('0': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('0': E2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * R-1: %LOOKUP('f': S3: 2)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 6 4
     C                   EVAL      N = %LOOKUP('f': S3: 2)
     C                   EVAL      MSG = 'R-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': S3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': S3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': S3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': S3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * R-2: %LOOKUP('f': S3: 5)
      * LOOKUP, LT, LE, GT, GE give 5 0 5 6 5
     C                   EVAL      N = %LOOKUP('f': S3: 5)
     C                   EVAL      MSG = 'R-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': S3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': S3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': S3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': S3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * R-3: %LOOKUP('f': S3: 2: 3)
      * LOOKUP, LT, LE, GT, GE give 4 3 4 0 4
     C                   EVAL      N = %LOOKUP('f': S3: 2: 3)
     C                   EVAL      MSG = 'R-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': S3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': S3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': S3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': S3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * R-4: %LOOKUP('b': S3: 2: 4)
      * LOOKUP, LT, LE, GT, GE give 2 0 2 3 2
     C                   EVAL      N = %LOOKUP('b': S3: 2: 4)
     C                   EVAL      MSG = 'R-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': S3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': S3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': S3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': S3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * R-5: %LOOKUP('e': S3: 4: 2)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 4 4
     C                   EVAL      N = %LOOKUP('e': S3: 4: 2)
     C                   EVAL      MSG = 'R-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('e': S3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('e': S3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('e': S3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('e': S3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * R-6: %LOOKUP('b': S3: 3)
      * LOOKUP, LT, LE, GT, GE give 0 0 0 3 3
     C                   EVAL      N = %LOOKUP('b': S3: 3)
     C                   EVAL      MSG = 'R-6 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': S3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': S3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': S3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': S3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * Q-1: %LOOKUP('f': T3: 2)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 0 2
     C                   EVAL      N = %LOOKUP('f': T3: 2)
     C                   EVAL      MSG = 'Q-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': T3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': T3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': T3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': T3: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * Q-2: %LOOKUP('f': T3: 5)
      * LOOKUP, LT, LE, GT, GE give 0 5 5 0 0
     C                   EVAL      N = %LOOKUP('f': T3: 5)
     C                   EVAL      MSG = 'Q-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': T3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': T3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': T3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': T3: 5)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * Q-3: %LOOKUP('f': T3: 2: 3)
      * LOOKUP, LT, LE, GT, GE give 2 4 2 0 2
     C                   EVAL      N = %LOOKUP('f': T3: 2: 3)
     C                   EVAL      MSG = 'Q-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('f': T3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('f': T3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('f': T3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('f': T3: 2: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * Q-4: %LOOKUP('b': T3: 2: 4)
      * LOOKUP, LT, LE, GT, GE give 5 0 5 4 5
     C                   EVAL      N = %LOOKUP('b': T3: 2: 4)
     C                   EVAL      MSG = 'Q-4 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': T3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': T3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': T3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': T3: 2: 4)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * Q-5: %LOOKUP('e': T3: 4: 2)
      * LOOKUP, LT, LE, GT, GE give 0 4 4 0 0
     C                   EVAL      N = %LOOKUP('e': T3: 4: 2)
     C                   EVAL      MSG = 'Q-5 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('e': T3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('e': T3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('e': T3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('e': T3: 4: 2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * Q-6: %LOOKUP('b': T3: 3)
      * LOOKUP, LT, LE, GT, GE give 5 0 5 4 5
     C                   EVAL      N = %LOOKUP('b': T3: 3)
     C                   EVAL      MSG = 'Q-6 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT('b': T3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE('b': T3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT('b': T3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE('b': T3: 3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   SETON                                        LR
