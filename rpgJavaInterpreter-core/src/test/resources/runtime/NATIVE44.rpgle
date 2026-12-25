      * XLATE and SUBST, natively. Run by NativeRuntimeTest, with the
      * native runtime off and on: the output must be the same (expected
      * values in the comments). RPG notes: fixed format, D = declarations
      * (VARYING = only its current characters), C = code. F:T XLATE S:P X
      * = X gets S with each character of F, from position P, replaced by
      * the one of T at the same place. N SUBST S:P X = the N characters of
      * S from P (to the end without N) put at the beginning of X, the rest
      * of X kept; SUBST(P) = X gets only them. EVAL = assignment, + of
      * strings joins them, DSPLY = displayed output (what the test
      * checks), SETON LR = end of program.
     DS                S              6    INZ('aabbcc')
     DX                S              6
     DY                S              3
     DV                S             10    VARYING
     DR                S             40    VARYING
      * ab to bc, in order: a becomes b, then every b becomes c: [cccccc]
     C     'ab':'bc'     XLATE     S             X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
      * a twice (aa to xy): its last replacement, y: [yybbcc]
     C     'aa':'xy'     XLATE     S             X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
      * from the 3rd: [aaBBCC]; from the 6th, the last: nothing [aabbcc]
     C     'abc':'ABC'   XLATE     S:3           X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
     C     'abc':'ABC'   XLATE     S:6           X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
      * into a 3-character variable: cut [AAB]; into a varying one: all
      * 6 [AABBCC]
     C     'abc':'ABC'   XLATE     S             Y
     C                   EVAL      R = '[' + Y + ']'
     C     R             DSPLY
     C     'abc':'ABC'   XLATE     S             V
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
      * SUBST: 2 from the 3rd (bb) over XXXXXX: [bbXXXX]; from the 5th to
      * the end (cc): [ccXXXX]; with (P), only them: [cc    ]
     C                   EVAL      X = 'XXXXXX'
     C     2             SUBST     S:3           X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
     C                   EVAL      X = 'XXXXXX'
     C                   SUBST     S:5           X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
     C                   EVAL      X = 'XXXXXX'
     C                   SUBST(P)  S:5           X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
      * SUBST into a shorter target: Y (3) gets the 4 from the 2nd, cut:
      * [abb]; a varying V of 2 (ZZ) is replaced by the 4: [abbc]; one of
      * 6 (ZZZZZZ) keeps its end: [abbcZZ]
     C     4             SUBST     S:2           Y
     C                   EVAL      R = '[' + Y + ']'
     C     R             DSPLY
     C                   EVAL      V = 'ZZ'
     C     4             SUBST     S:2           V
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
     C                   EVAL      V = 'ZZZZZZ'
     C     4             SUBST     S:2           V
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
     C                   SETON                                        LR
