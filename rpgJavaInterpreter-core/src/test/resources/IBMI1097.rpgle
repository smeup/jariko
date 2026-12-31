      * IBMI1097: a numeric field compared with *HIVAL or *LOVAL takes
      * the highest or lowest value of its type (jariko issue 1097).
      * Run by Ibmi1097Test.numbersComparedWithHivalAndLoval.
      *
      * DSPLY = the output the test asserts on; SETON LR = end.
      *
      * RPG notes: fixed format; D = declarations (S = standalone field:
      * length, type P packed, S zoned, I integer, U unsigned, B binary,
      * and decimals; DS = data structure with its subfields below it);
      * C = code. R collects one Y (the condition is true) or n for each
      * comparison, in this order: = <> < > <= >= with *HIVAL, the same
      * with *LOVAL, then *HIVAL = x, *HIVAL > x, *LOVAL < x. Expected:
      * x at its highest <YnnnYYnYnYnYYnY>, at its lowest
      * <nYYnYnYnnnYYnYn>, in between <nYYnYnnYnYnYnYY>. The last cases
      * use IFEQ IFNE IFGT IFLT WHENEQ, COMP (indicators 61 62 63 =
      * greater, less, equal) and CABEQ (go to a TAG when equal).
     D P50             S              5P 0
     D P52             S              5P 2
     D S50             S              5S 0
     D S52             S              5S 2
     D P300            S             30P 0
     D I3              S              3I 0
     D I5              S              5I 0
     D I10             S             10I 0
     D I20             S             20I 0
     D U3              S              3U 0
     D U5              S              5U 0
     D U10             S             10U 0
     D U20             S             20U 0
     D B40             S              4B 0
     D B90             S              9B 0
     D B92             S              9B 2
     D M               S             52
     D R               S             30    VARYING
     D ARR             S              5P 0 DIM(3)
     D DS1             DS
     D  SF                            5S 2
     D  SA                            3I 0 DIM(2)
     D Q               DS                  QUALIFIED
     D  N                             5P 0
     D IND             S              1N
      * K001 P50 = 99999: = <> < > <= >=
     C                   EVAL      P50 = 99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K001 <' + R + '>'
     C     M             DSPLY
      * K002 P50 = 99998: = <> < > <= >=
     C                   EVAL      P50 = 99998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K002 <' + R + '>'
     C     M             DSPLY
      * K003 P50 = -99999: = <> < > <= >=
     C                   EVAL      P50 = -99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K003 <' + R + '>'
     C     M             DSPLY
      * K004 P50 = -99998: = <> < > <= >=
     C                   EVAL      P50 = -99998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K004 <' + R + '>'
     C     M             DSPLY
      * K005 P50 = 0: = <> < > <= >=
     C                   EVAL      P50 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K005 <' + R + '>'
     C     M             DSPLY
      * K006 P52 = 999.99: = <> < > <= >=
     C                   EVAL      P52 = 999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K006 <' + R + '>'
     C     M             DSPLY
      * K007 P52 = 999.98: = <> < > <= >=
     C                   EVAL      P52 = 999.98
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K007 <' + R + '>'
     C     M             DSPLY
      * K008 P52 = -999.99: = <> < > <= >=
     C                   EVAL      P52 = -999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K008 <' + R + '>'
     C     M             DSPLY
      * K009 P52 = -999.98: = <> < > <= >=
     C                   EVAL      P52 = -999.98
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K009 <' + R + '>'
     C     M             DSPLY
      * K010 P52 = 0: = <> < > <= >=
     C                   EVAL      P52 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K010 <' + R + '>'
     C     M             DSPLY
      * K011 S50 = 99999: = <> < > <= >=
     C                   EVAL      S50 = 99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K011 <' + R + '>'
     C     M             DSPLY
      * K012 S50 = 99998: = <> < > <= >=
     C                   EVAL      S50 = 99998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K012 <' + R + '>'
     C     M             DSPLY
      * K013 S50 = -99999: = <> < > <= >=
     C                   EVAL      S50 = -99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K013 <' + R + '>'
     C     M             DSPLY
      * K014 S50 = -99998: = <> < > <= >=
     C                   EVAL      S50 = -99998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K014 <' + R + '>'
     C     M             DSPLY
      * K015 S50 = 0: = <> < > <= >=
     C                   EVAL      S50 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S50 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S50
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K015 <' + R + '>'
     C     M             DSPLY
      * K016 S52 = 999.99: = <> < > <= >=
     C                   EVAL      S52 = 999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K016 <' + R + '>'
     C     M             DSPLY
      * K017 S52 = 999.98: = <> < > <= >=
     C                   EVAL      S52 = 999.98
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K017 <' + R + '>'
     C     M             DSPLY
      * K018 S52 = -999.99: = <> < > <= >=
     C                   EVAL      S52 = -999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K018 <' + R + '>'
     C     M             DSPLY
      * K019 S52 = -999.98: = <> < > <= >=
     C                   EVAL      S52 = -999.98
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K019 <' + R + '>'
     C     M             DSPLY
      * K020 S52 = 0: = <> < > <= >=
     C                   EVAL      S52 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        S52 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < S52
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K020 <' + R + '>'
     C     M             DSPLY
      * K021 P300 = 999999999999999999999999999999: = <> < > <= >=
     C                   EVAL      P300 = 999999999999999999999999999999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K021 <' + R + '>'
     C     M             DSPLY
      * K022 P300 = 999999999999999999999999999998: = <> < > <= >=
     C                   EVAL      P300 = 999999999999999999999999999998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K022 <' + R + '>'
     C     M             DSPLY
      * K023 P300 = -999999999999999999999999999999: = <> < > <= >=
     C                   EVAL      P300 = -999999999999999999999999999999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K023 <' + R + '>'
     C     M             DSPLY
      * K024 P300 = -999999999999999999999999999998: = <> < > <= >=
     C                   EVAL      P300 = -999999999999999999999999999998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K024 <' + R + '>'
     C     M             DSPLY
      * K025 P300 = 0: = <> < > <= >=
     C                   EVAL      P300 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        P300 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < P300
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K025 <' + R + '>'
     C     M             DSPLY
      * K026 I3 = 127: = <> < > <= >=
     C                   EVAL      I3 = 127
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K026 <' + R + '>'
     C     M             DSPLY
      * K027 I3 = 126: = <> < > <= >=
     C                   EVAL      I3 = 126
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K027 <' + R + '>'
     C     M             DSPLY
      * K028 I3 = -128: = <> < > <= >=
     C                   EVAL      I3 = -128
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K028 <' + R + '>'
     C     M             DSPLY
      * K029 I3 = -127: = <> < > <= >=
     C                   EVAL      I3 = -127
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K029 <' + R + '>'
     C     M             DSPLY
      * K030 I3 = 0: = <> < > <= >=
     C                   EVAL      I3 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K030 <' + R + '>'
     C     M             DSPLY
      * K031 I5 = 32767: = <> < > <= >=
     C                   EVAL      I5 = 32767
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K031 <' + R + '>'
     C     M             DSPLY
      * K032 I5 = 32766: = <> < > <= >=
     C                   EVAL      I5 = 32766
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K032 <' + R + '>'
     C     M             DSPLY
      * K033 I5 = -32768: = <> < > <= >=
     C                   EVAL      I5 = -32768
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K033 <' + R + '>'
     C     M             DSPLY
      * K034 I5 = -32767: = <> < > <= >=
     C                   EVAL      I5 = -32767
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K034 <' + R + '>'
     C     M             DSPLY
      * K035 I10 = 2147483647: = <> < > <= >=
     C                   EVAL      I10 = 2147483647
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K035 <' + R + '>'
     C     M             DSPLY
      * K036 I10 = 2147483646: = <> < > <= >=
     C                   EVAL      I10 = 2147483646
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K036 <' + R + '>'
     C     M             DSPLY
      * K037 I10 = -2147483648: = <> < > <= >=
     C                   EVAL      I10 = -2147483648
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K037 <' + R + '>'
     C     M             DSPLY
      * K038 I10 = -2147483647: = <> < > <= >=
     C                   EVAL      I10 = -2147483647
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K038 <' + R + '>'
     C     M             DSPLY
      * K039 I20 = 9223372036854775807: = <> < > <= >=
     C                   EVAL      I20 = 9223372036854775807
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K039 <' + R + '>'
     C     M             DSPLY
      * K040 I20 = 9223372036854775806: = <> < > <= >=
     C                   EVAL      I20 = 9223372036854775806
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K040 <' + R + '>'
     C     M             DSPLY
      * K041 I20 = -9223372036854775808: = <> < > <= >=
     C                   EVAL      I20 = -9223372036854775808
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K041 <' + R + '>'
     C     M             DSPLY
      * K042 I20 = -9223372036854775807: = <> < > <= >=
     C                   EVAL      I20 = -9223372036854775807
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        I20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < I20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K042 <' + R + '>'
     C     M             DSPLY
      * K043 U3 = 255: = <> < > <= >=
     C                   EVAL      U3 = 255
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K043 <' + R + '>'
     C     M             DSPLY
      * K044 U3 = 254: = <> < > <= >=
     C                   EVAL      U3 = 254
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K044 <' + R + '>'
     C     M             DSPLY
      * K045 U3 = 0: = <> < > <= >=
     C                   EVAL      U3 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K045 <' + R + '>'
     C     M             DSPLY
      * K046 U3 = 1: = <> < > <= >=
     C                   EVAL      U3 = 1
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U3 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U3
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K046 <' + R + '>'
     C     M             DSPLY
      * K047 U5 = 65535: = <> < > <= >=
     C                   EVAL      U5 = 65535
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K047 <' + R + '>'
     C     M             DSPLY
      * K048 U5 = 65534: = <> < > <= >=
     C                   EVAL      U5 = 65534
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K048 <' + R + '>'
     C     M             DSPLY
      * K049 U5 = 0: = <> < > <= >=
     C                   EVAL      U5 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K049 <' + R + '>'
     C     M             DSPLY
      * K050 U5 = 1: = <> < > <= >=
     C                   EVAL      U5 = 1
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U5 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U5
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K050 <' + R + '>'
     C     M             DSPLY
      * K051 U10 = 4294967295: = <> < > <= >=
     C                   EVAL      U10 = 4294967295
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K051 <' + R + '>'
     C     M             DSPLY
      * K052 U10 = 4294967294: = <> < > <= >=
     C                   EVAL      U10 = 4294967294
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K052 <' + R + '>'
     C     M             DSPLY
      * K053 U10 = 0: = <> < > <= >=
     C                   EVAL      U10 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K053 <' + R + '>'
     C     M             DSPLY
      * K054 U10 = 1: = <> < > <= >=
     C                   EVAL      U10 = 1
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U10 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U10
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K054 <' + R + '>'
     C     M             DSPLY
      * K055 U20 = 18446744073709551615: = <> < > <= >=
     C                   EVAL      U20 = 18446744073709551615
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K055 <' + R + '>'
     C     M             DSPLY
      * K056 U20 = 18446744073709551614: = <> < > <= >=
     C                   EVAL      U20 = 18446744073709551614
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K056 <' + R + '>'
     C     M             DSPLY
      * K057 U20 = 0: = <> < > <= >=
     C                   EVAL      U20 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K057 <' + R + '>'
     C     M             DSPLY
      * K058 U20 = 1: = <> < > <= >=
     C                   EVAL      U20 = 1
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        U20 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < U20
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K058 <' + R + '>'
     C     M             DSPLY
      * K059 B40 = 9999: = <> < > <= >=
     C                   EVAL      B40 = 9999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K059 <' + R + '>'
     C     M             DSPLY
      * K060 B40 = 9998: = <> < > <= >=
     C                   EVAL      B40 = 9998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K060 <' + R + '>'
     C     M             DSPLY
      * K061 B40 = -9999: = <> < > <= >=
     C                   EVAL      B40 = -9999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K061 <' + R + '>'
     C     M             DSPLY
      * K062 B40 = -9998: = <> < > <= >=
     C                   EVAL      B40 = -9998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K062 <' + R + '>'
     C     M             DSPLY
      * K063 B40 = 0: = <> < > <= >=
     C                   EVAL      B40 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B40 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B40
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K063 <' + R + '>'
     C     M             DSPLY
      * K064 B90 = 999999999: = <> < > <= >=
     C                   EVAL      B90 = 999999999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K064 <' + R + '>'
     C     M             DSPLY
      * K065 B90 = 999999998: = <> < > <= >=
     C                   EVAL      B90 = 999999998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K065 <' + R + '>'
     C     M             DSPLY
      * K066 B90 = -999999999: = <> < > <= >=
     C                   EVAL      B90 = -999999999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K066 <' + R + '>'
     C     M             DSPLY
      * K067 B90 = -999999998: = <> < > <= >=
     C                   EVAL      B90 = -999999998
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K067 <' + R + '>'
     C     M             DSPLY
      * K068 B90 = 0: = <> < > <= >=
     C                   EVAL      B90 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B90 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B90
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K068 <' + R + '>'
     C     M             DSPLY
      * K069 B92 = 9999999.99: = <> < > <= >=
     C                   EVAL      B92 = 9999999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K069 <' + R + '>'
     C     M             DSPLY
      * K070 B92 = 9999999.98: = <> < > <= >=
     C                   EVAL      B92 = 9999999.98
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K070 <' + R + '>'
     C     M             DSPLY
      * K071 B92 = -9999999.99: = <> < > <= >=
     C                   EVAL      B92 = -9999999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K071 <' + R + '>'
     C     M             DSPLY
      * K072 B92 = -9999999.98: = <> < > <= >=
     C                   EVAL      B92 = -9999999.98
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K072 <' + R + '>'
     C     M             DSPLY
      * K073 B92 = 0: = <> < > <= >=
     C                   EVAL      B92 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        B92 >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < B92
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K073 <' + R + '>'
     C     M             DSPLY
      * K074 array element at its highest
     C                   EVAL      ARR(2) = 99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        ARR(2) >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = ARR(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > ARR(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < ARR(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K074 <' + R + '>'
     C     M             DSPLY
      * K075 zoned subfield at its lowest
     C                   EVAL      SF = -999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        SF = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SF >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = SF
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > SF
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < SF
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K075 <' + R + '>'
     C     M             DSPLY
      * K076 integer array subfield at its highest
     C                   EVAL      SA(2) = 127
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        SA(2) >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = SA(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > SA(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < SA(2)
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K076 <' + R + '>'
     C     M             DSPLY
      * K077 qualified subfield at its highest
     C                   EVAL      Q.N = 99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N = *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N <> *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N < *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N > *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N <= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N >= *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N = *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N <> *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N < *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N > *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N <= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        Q.N >= *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL = Q.N
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *HIVAL > Q.N
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   IF        *LOVAL < Q.N
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K077 <' + R + '>'
     C     M             DSPLY
      * K078 P50 highest *HIVAL: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      P50 = 99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     P50           IFEQ      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFNE      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFGT      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFLT      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     P50           WHENEQ    *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K078 <' + R + '>'
     C     M             DSPLY
      * K079 P50 highest *HIVAL: COMP (61 62 63) and CABEQ
     C                   SETOFF                                       616263
     C     P50           COMP      *HIVAL                             616263
     C                   EVAL      M = 'K079 <' + *IN61 + *IN62 + *IN63 + '>'
     C     M             DSPLY
     C                   EVAL      M = 'K079C <equal>'
     C     P50           CABEQ     *HIVAL        TK079
     C                   EVAL      M = 'K079C <not equal>'
     C     TK079         TAG
     C     M             DSPLY
      * K080 P50 lowest *LOVAL: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      P50 = -99999
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     P50           IFEQ      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFNE      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFGT      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFLT      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     P50           WHENEQ    *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K080 <' + R + '>'
     C     M             DSPLY
      * K081 P50 lowest *LOVAL: COMP (61 62 63) and CABEQ
     C                   SETOFF                                       616263
     C     P50           COMP      *LOVAL                             616263
     C                   EVAL      M = 'K081 <' + *IN61 + *IN62 + *IN63 + '>'
     C     M             DSPLY
     C                   EVAL      M = 'K081C <equal>'
     C     P50           CABEQ     *LOVAL        TK081
     C                   EVAL      M = 'K081C <not equal>'
     C     TK081         TAG
     C     M             DSPLY
      * K082 P50 zero *HIVAL: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      P50 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     P50           IFEQ      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFNE      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFGT      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     P50           IFLT      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     P50           WHENEQ    *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K082 <' + R + '>'
     C     M             DSPLY
      * K083 P50 zero *HIVAL: COMP (61 62 63) and CABEQ
     C                   SETOFF                                       616263
     C     P50           COMP      *HIVAL                             616263
     C                   EVAL      M = 'K083 <' + *IN61 + *IN62 + *IN63 + '>'
     C     M             DSPLY
     C                   EVAL      M = 'K083C <equal>'
     C     P50           CABEQ     *HIVAL        TK083
     C                   EVAL      M = 'K083C <not equal>'
     C     TK083         TAG
     C     M             DSPLY
      * K084 S52 highest *HIVAL: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      S52 = 999.99
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     S52           IFEQ      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     S52           IFNE      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     S52           IFGT      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     S52           IFLT      *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     S52           WHENEQ    *HIVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K084 <' + R + '>'
     C     M             DSPLY
      * K085 S52 highest *HIVAL: COMP (61 62 63) and CABEQ
     C                   SETOFF                                       616263
     C     S52           COMP      *HIVAL                             616263
     C                   EVAL      M = 'K085 <' + *IN61 + *IN62 + *IN63 + '>'
     C     M             DSPLY
     C                   EVAL      M = 'K085C <equal>'
     C     S52           CABEQ     *HIVAL        TK085
     C                   EVAL      M = 'K085C <not equal>'
     C     TK085         TAG
     C     M             DSPLY
      * K086 U5 zero *LOVAL: IFEQ IFNE IFGT IFLT WHENEQ
     C                   EVAL      U5 = 0
     C                   EVAL      R = ''
     C                   EVAL      R = R + 'n'
     C     U5            IFEQ      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     U5            IFNE      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     U5            IFGT      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C     U5            IFLT      *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDIF
     C                   EVAL      R = R + 'n'
     C                   SELECT
     C     U5            WHENEQ    *LOVAL
     C                   EVAL      %SUBST(R:%LEN(R):1) = 'Y'
     C                   ENDSL
     C                   EVAL      M = 'K086 <' + R + '>'
     C     M             DSPLY
      * K087 U5 zero *LOVAL: COMP (61 62 63) and CABEQ
     C                   SETOFF                                       616263
     C     U5            COMP      *LOVAL                             616263
     C                   EVAL      M = 'K087 <' + *IN61 + *IN62 + *IN63 + '>'
     C     M             DSPLY
     C                   EVAL      M = 'K087C <equal>'
     C     U5            CABEQ     *LOVAL        TK087
     C                   EVAL      M = 'K087C <not equal>'
     C     TK087         TAG
     C     M             DSPLY
     C                   SETON                                        LR
