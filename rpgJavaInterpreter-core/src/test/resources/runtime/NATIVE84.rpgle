      * Long strings that a statement left to the old runtime (the one with
      * %SQRT, in a loop, which the test keeps there) names stay with the old
      * runtime, since copying them to and from the native runtime at every pass
      * would cost too much: the other EVALs that read and assign them still run
      * natively. Run by NativeRuntimeTest, with the native runtime off and on:
      * the output must be the same. RPG notes: fixed format, D = declarations
      * (L: fixed-length string of 2000 characters; LV: varying string of up to
      * 1500; N: number; R: varying string), C = code. %SQRT = square root;
      * %TRIM = without blanks at both ends; %LEN = length; %SUBST(S:P:N) = N
      * characters of S from P; %CHAR = a number as text; + of strings joins
      * them; EVAL = assignment; DO = counted loop; DSPLY = displayed output
      * (what the test checks); SETON LR = end of program.
     DL                S           2000
     DLV               S           1500    VARYING
     DN                S              5  0
     DR                S             60    VARYING
      * Each pass adds ab to L and x to LV: ababab and xxx, N is 9
     C                   DO        3
     C                   EVAL      L = %TRIM(L) + 'ab'
     C                   EVAL      LV = LV + 'x'
     C                   EVAL      N = %SQRT(%LEN(LV) * %LEN(LV)) +
     C                             %LEN(%TRIM(L))
     C                   ENDDO
     C                   EVAL      R = %CHAR(N) + ' ' +
     C                             %CHAR(%LEN(%TRIM(L))) + ' ' +
     C                             %SUBST(L:1:6) + ' ' +
     C                             %CHAR(%LEN(LV)) + ' ' + LV
     C     R             DSPLY
      * x before L: 2001 characters, cut to the 2000 of L: xababab
     C                   EVAL      L = 'x' + L
     C                   EVAL      R = %CHAR(%LEN(%TRIM(L))) + ' ' +
     C                             %TRIM(L)
     C     R             DSPLY
     C                   SETON                                        LR
