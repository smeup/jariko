      * EVALR, XLATE and SUBST into fields of a data structure, natively.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments). RPG
      * notes: fixed format, D = declarations; DS = data structure, whose
      * fields share its bytes: FROM and TO are their positions (ALL
      * covers F1 and F2). C = code. EVALR = assignment aligned to the
      * right; F:T XLATE S R = S with each character of F turned into the
      * one of T, into R; N SUBST S:P R = N characters of S from P over the
      * start of R ((P) = R blanked first). EVAL = assignment, + of strings
      * joins them, EXSR/BEGSR = subroutine call, FOR = loop, DSPLY =
      * displayed output (what the test checks), SETON LR = end of program.
     DDS1              DS
     D F1                      1      6
     D F2                      7      8    INZ('zz')
     D ALL                     1      8
     DS                S              6    INZ('aabbcc')
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * EVALR: [    ABzz]
     C                   EVALR     F1 = 'AB'
     C                   EXSR      SHOW
      * XLATE of S into F1: [AABBcczz]
     C     'ab':'AB'     XLATE     S             F1
     C                   EXSR      SHOW
      * SUBST of 3 characters of S from 2 over the start of F1:
      * [abbBcczz]; with (P): [abb   zz]
     C     3             SUBST     S:2           F1
     C                   EXSR      SHOW
     C     3             SUBST(P)  S:2           F1
     C                   EXSR      SHOW
     C                   ENDFOR
     C                   SETON                                        LR
      * SHOW: displays all the bytes of the data structure
     C     SHOW          BEGSR
     C                   EVAL      R = '[' + ALL + ']'
     C     R             DSPLY
     C                   ENDSR
