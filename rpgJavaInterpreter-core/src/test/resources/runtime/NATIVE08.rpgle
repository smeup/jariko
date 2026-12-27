      * String assignments (EVAL) that the native runtime runs without the
      * old one: literals, variables, %TRIM, %TRIMR, %TRIML, %SUBST and +.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments, between
      * brackets to show the blanks).
      * RPG notes: fixed format, D = declarations (S = standalone, the
      * number = length; VARYING = the length changes with the value, up to
      * the number), C = code, EVAL = assignment. A fixed-length variable is
      * always completed with blanks; a value longer than the variable is
      * cut. %SUBST(s:start:length) takes length characters from start
      * (from 1), %TRIM/%TRIMR/%TRIML remove the blanks at both ends, at the
      * right, at the left; + joins strings. DSPLY = displayed output (what
      * the test checks), SETON LR = end.
     DA                S              6    INZ('HELLO ')
     DP                S              8    INZ('  AB C  ')
     DS                S              8
     DL                S             30
     DV                S             10    VARYING
     DR                S             12
     DW                S             40
     D N               S              3  0
      * A whole fixed-length variable, trailing blank included: [HELLO ]
     C                   EVAL      W = '[' + A + ']'
     C     W             DSPLY
      * The three trims of '  AB C  ': [AB C] [  AB C] [AB C  ]
     C                   EVAL      W = '[' + %TRIM(P) + ']'
     C     W             DSPLY
     C                   EVAL      W = '[' + %TRIMR(P) + ']'
     C     W             DSPLY
     C                   EVAL      W = '[' + %TRIML(P) + ']'
     C     W             DSPLY
      * %SUBST of HELLO_: inside [ELL], to the end [O ], past the end
      * completed with blanks [O   ], start past the end without length
      * [ ] (one blank, as the old runtime gives), length 0 = an empty
      * string [] (as on IBM i, #1076)
     C                   EVAL      W = '[' + %SUBST(A:2:3) + ']'
     C     W             DSPLY
     C                   EVAL      W = '[' + %SUBST(A:5) + ']'
     C     W             DSPLY
     C                   EVAL      W = '[' + %SUBST(A:5:4) + ']'
     C     W             DSPLY
     C                   EVAL      W = '[' + %SUBST(A:9) + ']'
     C     W             DSPLY
     C                   EVAL      N = 0
     C                   EVAL      W = '[' + %SUBST(A:1:N) + ']'
     C     W             DSPLY
      * A varying variable keeps the blanks of its value: [AB  ]. As the
      * left side of +, it keeps them too (issue #896): [AB  X]. A value
      * longer than 10 is cut: [ABCDEFGHIJ]
     C                   EVAL      V = 'AB  '
     C                   EVAL      W = '[' + V + ']'
     C     W             DSPLY
     C                   EVAL      R = V + 'X'
     C                   EVAL      W = '[' + %TRIMR(R) + ']'
     C     W             DSPLY
     C                   EVAL      V = 'ABCDEFGHIJKLMN'
     C                   EVAL      W = '[' + V + ']'
     C     W             DSPLY
     C     V             DSPLY
      * A variable assigned from itself: [CDEFGH  ] then [CDEFGH  ] again
      * after %TRIM, then [EFGHCDEF] from two pieces of itself
     C                   EVAL      S = 'ABCDEFGH'
     C                   EVAL      S = %SUBST(S:3)
     C                   EVAL      W = '[' + S + ']'
     C     W             DSPLY
     C                   EVAL      S = %TRIM(S)
     C                   EVAL      W = '[' + S + ']'
     C     W             DSPLY
     C                   EVAL      S = %SUBST(S:3:4) + %SUBST(S:1:4)
     C                   EVAL      W = '[' + S + ']'
     C     W             DSPLY
      * A long variable grown in a loop: [XXX], then a shorter value must
      * blank the rest: [A], and the variable keeps its 30 characters:
      * [A followed by 29 blanks]
     C                   DO        3
     C                   EVAL      L = %TRIMR(L) + 'X'
     C                   ENDDO
     C                   EVAL      W = '[' + %TRIMR(L) + ']'
     C     W             DSPLY
     C                   EVAL      L = 'LONG VALUE OF TWENTY CHARS'
     C                   EVAL      L = 'A'
     C                   EVAL      W = '[' + %TRIMR(L) + ']'
     C     W             DSPLY
     C                   EVAL      W = '[' + L + ']'
     C     W             DSPLY
      * Mixed with statements of the old runtime: MOVEL changes S, the
      * native EVAL reads it [ZZGHCDEF]; %SCAN (old runtime) reads the
      * value the native EVAL gave to L: 2
     C                   MOVEL     'ZZ'          S
     C                   EVAL      W = '[' + S + ']'
     C     W             DSPLY
     C                   EVAL      L = 'XYZ'
     C                   EVAL      N = %SCAN('YZ':L)
     C     N             DSPLY
     C                   SETON                                        LR
