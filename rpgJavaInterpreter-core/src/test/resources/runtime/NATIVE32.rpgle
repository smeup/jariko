      * Conditions on strings: =, <>, <, <=, > and >= in IF, DOW and WHEN,
      * and the fixed-format IFEQ and IFLE, all run natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations (5 = 5 characters, padded with
      * blanks; VARYING = only its current characters; INZ = initial
      * value), C = code. EVAL = assignment, + of strings joins them,
      * IF/ELSE/ENDIF, DOW = loop while true, SELECT/WHEN/OTHER = switch,
      * IFEQ A B = if A equals B, DSPLY = displayed output (what the test
      * checks), SETON LR = end. = and <> ignore trailing blanks; <, <=
      * and > compare the strings in EBCDIC order (lowercase, then
      * uppercase, then digits), the shorter padded with blanks to the
      * length of the longer one: 'AB   ' equals 'AB'.
     DA                S              5    INZ('AB')
     DV                S             10    VARYING INZ('AB  ')
     DLO               S              1    INZ('a')
     DUP               S              1    INZ('A')
     DS                S             10    VARYING INZ('')
     DR                S             30    VARYING
     DN                S              5  0
      * Each condition adds Y (true) or N (false) to R:
      * YNNYYNYNYYYY
      * trailing blanks ignored: Y
     C                   IF        A = 'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        A <> 'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * 'AB' padded is 'AB   ': not greater (N), <= (Y)
     C                   IF        A > 'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        A <= 'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * greater or equal without blanks: Y
     C                   IF        A >= 'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        A < 'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * 'AB  ' and 'AB   ' without blanks: Y
     C                   IF        V = A
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * 'AB  ' padded is 'AB   ': not smaller: N
     C                   IF        V < A
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * EBCDIC: 'a' before 'A': Y
     C                   IF        LO < UP
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * EBCDIC: digits after letters: Y
     C                   IF        '1' > 'Z'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
      * computed values: Y
     C                   IF        %TRIM(A) + '!' = %SUBST('XAB!' : 2)
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C                   IF        %TRIM(A) + 'C' > %TRIM(A) + 'B'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     R             DSPLY
      * X added until S is XXXX: 4 times, so 4 XXXX
     C                   DOW       S <> 'XXXX'
     C                   EVAL      S = S + 'X'
     C                   EVAL      N = N + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(N) + ' ' + S
     C     R             DSPLY
      * Fixed format: A equals AB (Y), A is <= AB (Y): YY
     C                   EVAL      R = ''
     C     A             IFEQ      'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     A             IFLE      'AB'
     C                   EVAL      R = R + 'Y'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     R             DSPLY
      * 'a' is not >= 'b', which comes after it, but = 'a': LOWER A
     C                   SELECT
     C                   WHEN      LO >= 'b'
     C                   EVAL      R = 'LOWER B'
     C                   WHEN      LO = 'a'
     C                   EVAL      R = 'LOWER A'
     C                   OTHER
     C                   EVAL      R = 'NONE'
     C                   ENDSL
     C     R             DSPLY
     C                   SETON                                        LR
