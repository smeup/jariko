      * NATIVE444: numbers the old runtime holds read by %SUBST and %EDITC,
      * %EDITC of products of literals and of %ABS, *ALL'x' into whole
      * arrays, *LOVAL and *HIVAL into strings. Run by NativeRuntimeTest.
      * oldNumbersInSubstAndEditcAndFigurativesIntoArraysAndStrings, which
      * keeps the statement with KEPT on the old runtime (it names I, L,
      * F and X, so the old runtime holds them) and expects the same
      * output on both runtimes and only the KEPT statement left to the
      * old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; DIM = array; VARYING = variable
      * length; INZ = initial value); C = code. EVAL = assignment;
      * DO n ... ENDDO = loop of n passes; %SUBST(S:start:length) = part
      * of S; %EDITC(n:code) = n edited as text by an edit code; %ABS =
      * absolute value; %LEN = length; *ALL'x' = x repeated; *LOVAL and
      * *HIVAL = lowest and highest characters; IF ... ENDIF = condition;
      * %CHAR = a value as text; + joins strings; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DS                S             20    INZ('abcdefghijklmnopqrst')
     DI                S              5  0 INZ(3)
     DL                S              5  0 INZ(4)
     DF                S              5  0 INZ(12)
     DX                S              7  2 INZ(-1234.56)
     DKEPT             S              9  2
     DAR               S              5    DIM(3)
     DS3               S              3
     DV5               S              5    VARYING
     DR                S             60    VARYING
      * Kept on the old runtime: it names I, L, F and X
     C                   DO        1
     C                   EVAL      KEPT = I + L + F + X
     C                   ENDDO
      * Parts of S at I + L = 7 (5 characters: F - L - I), at L + 1 = 5 (2
      * characters) and from F = 12 to the end. Expected:
      * ghijk|ef|lmnopqrst
     C                   EVAL      R = %SUBST(S : I + L : F - L - I) + '|'
     C                             + %SUBST(S : L + 1 : 2) + '|'
     C                             + %SUBST(S : F)
     C     R             DSPLY
      * X and I edited with the codes 1, J and Z. Expected:
      * [ 1,234.56][ 1,234.56-][ 123456][    3] (Z has no decimal point)
     C                   EVAL      R = '[' + %EDITC(X:'1') + ']['
     C                             + %EDITC(X:'J') + '][' + %EDITC(X:'Z') + ']['
     C                             + %EDITC(I:'Z') + ']'
     C     R             DSPLY
      * %EDITC of a product of literals and of %ABS of a literal, and
      * the length of the first (2 * 3 has one digit). Expected: 6|2.5|1
     C                   EVAL      R = %TRIM(%EDITC(2 * 3:'Z')) + '|'
     C                             + %TRIM(%EDITC(%ABS(-2.5):'1')) + '|'
     C                             + %CHAR(%LEN(%EDITC(2 * 3:'Z')))
     C     R             DSPLY
      * *ALL'ab' into the whole array AR: each element ababa. Expected:
      * ababa ababa ababa
     C                   EVAL      AR = *ALL'ab'
     C                   EVAL      R = AR(1) + ' ' + AR(2) + ' ' + AR(3)
     C     R             DSPLY
      * *LOVAL and *HIVAL into S3 and V5, then compared with them: L when
      * equal to *LOVAL, H when equal to *HIVAL, B when blank, then the
      * length of V5. Expected: L H 5
     C                   EVAL      S3 = *LOVAL
     C                   EVAL      V5 = *HIVAL
     C                   EVAL      R = ''
     C     S3            IFEQ      *LOVAL
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C     S3            IFEQ      *BLANKS
     C                   EVAL      R = R + 'B'
     C                   ENDIF
     C     V5            IFEQ      *HIVAL
     C                   EVAL      R = R + ' H'
     C                   ENDIF
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(V5))
     C     R             DSPLY
     C                   SETON                                        LR
