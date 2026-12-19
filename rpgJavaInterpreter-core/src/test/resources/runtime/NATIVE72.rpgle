      * *ZEROS as a number and MOVE of *ON or *OFF into indicators,
      * natively. Run by NativeRuntimeTest, with the native runtime off
      * and on: the output must be the same. RPG notes: fixed format,
      * D = declarations (N packed 5 digits, 2 decimals; Z zoned 3
      * digits; I packed 5 digits), C = code. *ZEROS (or *ZERO) = the
      * figurative constant zero; Z-ADD A B = B set to A; A IFGT B =
      * IF A > B (IFLT <, IFEQ =); *IN40 = indicator 40, *IN(J) =
      * indicator number J; MOVE and MOVEL of *ON or *OFF switch it on or
      * off; EVAL = assignment; %CHAR = number as text; + of strings joins
      * them; FOR = loop; DSPLY = displayed output (what the test checks);
      * SETON LR = end.
     DN                S              5  2
     DZ                S              3S 0
     DI                S              5  0
     DK                S              3  0
     DJ                S              3  0
     DR                S             30    VARYING
     C                   FOR       K = 1 TO 2
      * Set to zero by Z-ADD and by EVAL: 0 0 Z (both zero). These two
      * assignments run on the old runtime, which stores *ZEROS itself:
      * into N, which has decimals, it would read back as 0 instead of
      * .00 (issue #884), so N is only compared with it
     C                   EVAL      I = 12 * K
     C                   EVAL      Z = 7 * K
     C                   Z-ADD     *ZEROS        I
     C                   EVAL      Z = *ZERO
     C                   EVAL      R = %CHAR(I) + ' ' + %CHAR(Z)
     C                   IF        I = *ZEROS AND Z = *ZEROS
     C                   EVAL      R = R + ' Z'
     C                   ENDIF
     C     R             DSPLY
      * N against *ZEROS, for N -1.50, .00 and 1.50 (in the first pass)
      * and -3.00, .00, 3.00 (in the second): LT, EQ then GT
     C                   EVAL      N = -1.5 * K
     C                   EXSR      SIGN
     C                   Z-ADD     0             N
     C                   EXSR      SIGN
     C                   EVAL      N = 1.5 * K
     C                   EXSR      SIGN
      * Indicators 40, 41 and 42, after J = 41 + K is switched on: 1 0 1,
      * then 0 1 0
      * after the second pass has set 40 off and 41 on (J = 43)
     C                   IF        K = 1
     C                   MOVE      *ON           *IN40
     C                   MOVEL     *OFF          *IN41
     C                   ELSE
     C                   MOVEL     *OFF          *IN40
     C                   MOVE      *ON           *IN41
     C                   ENDIF
     C                   MOVE      *OFF          *IN42
     C                   MOVE      *OFF          *IN43
     C                   EVAL      J = 41 + K
     C                   MOVE      *ON           *IN(J)
     C                   EVAL      R = %CHAR(*IN40) + ' ' + %CHAR(*IN41)
     C                   EVAL      R = R + ' ' + %CHAR(*IN42)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * Displays LT, EQ or GT: N compared with *ZEROS, fixed form
     C     SIGN          BEGSR
     C     N             IFLT      *ZEROS
     C     'LT'          DSPLY
     C                   ENDIF
     C     *ZEROS        IFEQ      N
     C     'EQ'          DSPLY
     C                   ENDIF
     C     *ZERO         IFLT      N
     C     'GT'          DSPLY
     C                   ENDIF
     C                   ENDSR
