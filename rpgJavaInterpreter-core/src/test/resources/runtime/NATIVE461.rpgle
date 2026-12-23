      * NATIVE461: a variable passed by reference to a shorter
      * parameter of a procedure, run by NativeRuntimeTest.shorter
      * Parameters, which expects the same output on both runtimes and
      * no statement left to the old runtime. As on IBM i (jariko issue
      * 998) the procedure changes only the bytes of its parameter: a
      * longer string and a longer data structure keep the bytes after
      * them, a string as long as the parameter gets it all.
      *
      * RPG notes: see NATIVE347 and NATIVE310 (a parameter without
      * VALUE is passed by reference). DS = data structure, its fields
      * below it, EVAL DS = 'text' fills it. N gives the native runtime
      * a number of its own.
     DPUPD             PR
     DpA                              4
     DPNUP             PR             5  0
     DpA                              4
     DS10              S             10
     DS4               S              4
     DDS               DS
     D  F1                            3
     D  F2                            5
     DN                S              5  0
     DR                S             60    VARYING
      * S10 keeps its last 6 characters, S4 gets 'zz  ', DS keeps its
      * last 4 (passed to PNUP in an expression, which returns 2).
      * Expected: [zz  456789][zz  ][zz  5678] 2
     C                   EVAL      N = 1
     C                   EVAL      S10 = '0123456789'
     C                   EVAL      S4 = 'abcd'
     C                   EVAL      DS = '12345678'
     C                   CALLP     PUPD(S10)
     C                   CALLP     PUPD(S4)
     C                   EVAL      N = PNUP(DS)
     C                   EVAL      R = '[' + S10 + '][' + S4 + '][' + DS + '] '
     C                             + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
      * PUPD writes 'zz' into its 4 characters
     PPUPD             B
     DPUPD             PI
     DpA                              4
     C                   EVAL      pA = 'zz'
     PPUPD             E
      * PNUP writes 'zz' into its 4 characters and returns 2
     PPNUP             B
     DPNUP             PI             5  0
     DpA                              4
     C                   EVAL      pA = 'zz'
     C                   RETURN    2
     PPNUP             E
