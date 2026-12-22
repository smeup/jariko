      * NATIVE424: DOWxx, DOUxx and COMP comparing factors that are not
      * two numbers nor two strings. Run by
      * NativeRuntimeTest.dowxxOfIndicatorsBlanksAndUnlimitedStrings,
      * which expects the same output on both runtimes and no statement
      * left to the old one. Indicators compare *OFF before *ON. A
      * string compared with *BLANKS is equal when it is blank and else
      * SMALLER, even 'B', which is greater than blanks on IBM i: the
      * old runtime does so (DOWGT *BLANKS never loops, DOWLT *BLANKS
      * loops while the string is not blank) and the native runtime
      * copies it. Unlimited strings: the old runtime compares their
      * toString, the text "UnlimitedStringValue(value=...)", so 'abc'
      * and 'abc ' differ (IBM i: equal); 'abc' is still smaller than
      * 'abd'. The native runtime compares them with the same old
      * function.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; N = indicator; VARYING = varying length; a '0' in the
      * type column with no length = unlimited string); C = code. X
      * DOWxx Y = loop while X xx Y (EQ, NE, GT, GE, LT, LE); X DOUxx Y
      * = loop until X xx Y, the body runs at least once; ENDDO ends the
      * loop. X COMP Y sets the indicators of columns 71-76: 50 when X
      * is greater, 51 when smaller, 52 when equal. *INxx = indicator
      * xx; EVAL = assignment; IF ... ENDIF = condition; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DCNT              S              3  0
     DS1               S              5
     DV1               S              5    VARYING
     DU1               S               0
     DU2               S               0
     DFLAG             S              1N
     DC1               S              1
     DRES              S             40    VARYING
      * Indicators: CNT 3 after the first loop, 4, then 14
     C                   EVAL      CNT = 0
     C     *IN35         DOWEQ     *OFF
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT = 3
     C                   EVAL      *IN35 = *ON
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      FLAG = *OFF
     C     *ON           DOWGT     FLAG
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      FLAG = *ON
     C                   ENDDO
     C     FLAG          DOUEQ     *OFF
     C                   EVAL      CNT = CNT + 10
     C                   EVAL      FLAG = *OFF
     C                   ENDDO
     C                   EVAL      RES = %CHAR(CNT)
     C     RES           DSPLY
      * *BLANKS: DOWNE loops once (15); DOWGT never (old runtime:
      * 'B' is smaller than *BLANKS); DOWLT once (16); an empty
      * varying string is blank (17); COMP of a blank string sets 52
     C                   EVAL      S1 = 'A'
     C     S1            DOWNE     *BLANKS
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      S1 = *BLANKS
     C                   ENDDO
     C                   EVAL      S1 = 'B'
     C     S1            DOWGT     *BLANKS
     C                   EVAL      CNT = 99
     C                   EVAL      S1 = *BLANKS
     C                   ENDDO
     C     S1            DOWLT     *BLANKS
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      S1 = *BLANKS
     C                   ENDDO
     C     V1            DOUNE     *BLANKS
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      V1 = 'x'
     C                   ENDDO
     C     S1            COMP      *BLANKS                            505152
     C                   EVAL      RES = %CHAR(CNT) + ' ' + %CHAR(*IN50)
     C                   EVAL      RES = RES + %CHAR(*IN51) + %CHAR(*IN52)
     C     RES           DSPLY
      * Unlimited strings: 'abc' differs from 'abc  ' (18), 'abc' is
      * smaller than 'abd' (19)
     C                   EVAL      U1 = 'abc'
     C                   EVAL      U2 = 'abc  '
     C     U1            DOWNE     U2
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      U2 = 'abc'
     C                   ENDDO
     C                   EVAL      U2 = 'abd'
     C     U1            DOWLT     U2
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      U1 = 'abe'
     C                   ENDDO
     C                   EVAL      RES = %CHAR(CNT)
     C     RES           DSPLY
      * A string and an indicator: '1' equals *ON and is greater than
      * *OFF (52, then 50); DOWEQ *ON loops once (20)
     C                   EVAL      C1 = '1'
     C     C1            COMP      *ON                                505152
     C                   EVAL      RES = %CHAR(*IN50) + %CHAR(*IN51)
     C                   EVAL      RES = RES + %CHAR(*IN52)
     C     C1            COMP      *OFF                               505152
     C                   EVAL      RES = RES + ' ' + %CHAR(*IN50) + %CHAR(*IN51)
     C                   EVAL      RES = RES + %CHAR(*IN52)
     C     C1            DOWEQ     *ON
     C                   EVAL      CNT = CNT + 1
     C                   EVAL      C1 = '0'
     C                   ENDDO
     C                   EVAL      RES = RES + ' ' + %CHAR(CNT)
     C     RES           DSPLY
     C                   SETON                                        LR
