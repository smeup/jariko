      * IBMI1044B: an indicator compared with *ZEROS, *ZERO or *ALL'0'
      * is like a character '0' or '1' (jariko issue 1044).
      * Run by Ibmi1044Test.comparisonsOfIndicatorsWithZeros.
      *
      * RPG notes: fixed format; D = declarations (N = indicator, DIM
      * = array, DS = data structure); C = code. R collects one Y (the
      * condition is true) or n for each comparison, in the order given
      * in the comment of the case. K01-K08 compare after EVAL *ZEROS,
      * K09-K16 an indicator set off, K17-K24 an indicator set on.
      * Expected: off <YnnnYYYYY> and <YnnnY>, on <nYnYnYnnn> and
      * <nYYnn>.
     D M               S             52
     D IND             S              1N
     D AI              S              1N   DIM(3)
     D DS1             DS
     D  SI                             N
     D R               S             10    VARYING
      * K01 IND after EVAL *ZEROS: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *ZEROS
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = IND
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K01 <' + R + '>'
     C     M             DSPLY
      * K02 IND after EVAL *ZEROS: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     IND           IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     IND           WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K02 <' + R + '>'
     C     M             DSPLY
      * K03 *IN50 after EVAL *ZEROS: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *ZEROS
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = *IN50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K03 <' + R + '>'
     C     M             DSPLY
      * K04 *IN50 after EVAL *ZEROS: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     *IN50         IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     *IN50         WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K04 <' + R + '>'
     C     M             DSPLY
      * K05 AI(2) after EVAL *ZEROS: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      AI(2) = *ON
     C                   EVAL      AI(2) = *ZEROS
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = AI(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K05 <' + R + '>'
     C     M             DSPLY
      * K06 AI(2) after EVAL *ZEROS: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     AI(2)         WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K06 <' + R + '>'
     C     M             DSPLY
      * K07 SI after EVAL *ZEROS: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *ZEROS
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = SI
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K07 <' + R + '>'
     C     M             DSPLY
      * K08 SI after EVAL *ZEROS: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     SI            IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     SI            WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K08 <' + R + '>'
     C     M             DSPLY
      * K09 IND after off: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *OFF
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = IND
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K09 <' + R + '>'
     C     M             DSPLY
      * K10 IND after off: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     IND           IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     IND           WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K10 <' + R + '>'
     C     M             DSPLY
      * K11 *IN50 after off: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *OFF
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = *IN50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K11 <' + R + '>'
     C     M             DSPLY
      * K12 *IN50 after off: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     *IN50         IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     *IN50         WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K12 <' + R + '>'
     C     M             DSPLY
      * K13 AI(2) after off: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      AI(2) = *ON
     C                   EVAL      AI(2) = *OFF
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = AI(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K13 <' + R + '>'
     C     M             DSPLY
      * K14 AI(2) after off: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     AI(2)         WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K14 <' + R + '>'
     C     M             DSPLY
      * K15 SI after off: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *OFF
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = SI
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K15 <' + R + '>'
     C     M             DSPLY
      * K16 SI after off: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     SI            IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     SI            WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K16 <' + R + '>'
     C     M             DSPLY
      * K17 IND after on: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *ON
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = IND
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        IND = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K17 <' + R + '>'
     C     M             DSPLY
      * K18 IND after on: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     IND           IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     IND           IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     IND           WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K18 <' + R + '>'
     C     M             DSPLY
      * K19 *IN50 after on: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *ON
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = *IN50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *IN50 = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K19 <' + R + '>'
     C     M             DSPLY
      * K20 *IN50 after on: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     *IN50         IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     *IN50         IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     *IN50         WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K20 <' + R + '>'
     C     M             DSPLY
      * K21 AI(2) after on: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      AI(2) = *ON
     C                   EVAL      AI(2) = *ON
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = AI(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        AI(2) = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K21 <' + R + '>'
     C     M             DSPLY
      * K22 AI(2) after on: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     AI(2)         IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     AI(2)         WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K22 <' + R + '>'
     C     M             DSPLY
      * K23 SI after on: = <> < > <= >=, reversed, *ZERO, *ALL'0'
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI <> *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI < *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI > *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI <= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI >= *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *ZEROS = SI
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ZERO
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SI = *ALL'0'
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K23 <' + R + '>'
     C     M             DSPLY
      * K24 SI after on: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     SI            IFEQ      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFNE      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFGT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     SI            IFLT      *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     SI            WHENEQ    *ZEROS
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K24 <' + R + '>'
     C     M             DSPLY
     C                   SETON                                        LR
