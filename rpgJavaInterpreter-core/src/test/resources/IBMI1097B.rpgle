      * IBMI1097B: limits of binary subfields (jariko issue 1097). A
      * binary declared by From/To positions holds 4 digits in 2 bytes
      * and 9 in 4 bytes; declared by length it holds that many digits.
      * Run by Ibmi1097Test.limitsOfBinarySubfields.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * with its subfields: From and To positions, or length, type B =
      * binary, decimals); C = code; DSPLY = the output the test asserts
      * on; SETON LR = end of program. K01-K07: R is Y (true) or n for
      * = *HIVAL and > *HIVAL; K08-K11 the value after *HIVAL, K12-K15
      * after *LOVAL.
     D DS1             DS
     D  BP2                    1      2B 0
     D  BP4                    3      6B 0
     D DS2             DS
     D  BL2                           2B 0
     D  BL4                           4B 0
     D M               S             52
     D R               S             10    VARYING
      * K01 BP2 = 99: = and > *HIVAL
     C                   EVAL      BP2 = 99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BP2 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BP2 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K01 <' + R + '>'
     C     M             DSPLY
      * K02 BP2 = 100: = and > *HIVAL
     C                   EVAL      BP2 = 100
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BP2 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BP2 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K02 <' + R + '>'
     C     M             DSPLY
      * K03 BP2 = 9999: = and > *HIVAL
     C                   EVAL      BP2 = 9999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BP2 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BP2 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K03 <' + R + '>'
     C     M             DSPLY
      * K04 BP4 = 9999: = and > *HIVAL
     C                   EVAL      BP4 = 9999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BP4 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BP4 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K04 <' + R + '>'
     C     M             DSPLY
      * K05 BP4 = 999999999: = and > *HIVAL
     C                   EVAL      BP4 = 999999999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BP4 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BP4 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K05 <' + R + '>'
     C     M             DSPLY
      * K06 BL2 = 99: = and > *HIVAL
     C                   EVAL      BL2 = 99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BL2 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BL2 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K06 <' + R + '>'
     C     M             DSPLY
      * K07 BL4 = 9999: = and > *HIVAL
     C                   EVAL      BL4 = 9999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        BL4 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        BL4 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K07 <' + R + '>'
     C     M             DSPLY
     C                   EVAL      BP2 = *HIVAL
     C                   EVAL      M = 'K08 <' + %CHAR(BP2) + '>'
     C     M             DSPLY
     C                   EVAL      BP4 = *HIVAL
     C                   EVAL      M = 'K09 <' + %CHAR(BP4) + '>'
     C     M             DSPLY
     C                   EVAL      BL2 = *HIVAL
     C                   EVAL      M = 'K10 <' + %CHAR(BL2) + '>'
     C     M             DSPLY
     C                   EVAL      BL4 = *HIVAL
     C                   EVAL      M = 'K11 <' + %CHAR(BL4) + '>'
     C     M             DSPLY
     C                   EVAL      BP2 = *LOVAL
     C                   EVAL      M = 'K12 <' + %CHAR(BP2) + '>'
     C     M             DSPLY
     C                   EVAL      BP4 = *LOVAL
     C                   EVAL      M = 'K13 <' + %CHAR(BP4) + '>'
     C     M             DSPLY
     C                   EVAL      BL2 = *LOVAL
     C                   EVAL      M = 'K14 <' + %CHAR(BL2) + '>'
     C     M             DSPLY
     C                   EVAL      BL4 = *LOVAL
     C                   EVAL      M = 'K15 <' + %CHAR(BL4) + '>'
     C     M             DSPLY
     C                   SETON                                        LR
