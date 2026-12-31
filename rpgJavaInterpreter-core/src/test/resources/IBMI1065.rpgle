      * IBMI1065: *LOVAL and *HIVAL assigned to numbers of up to 63
      * digits (jariko issue 1065).
      * Run by Ibmi1097Test.hivalAndLovalIntoLongNumbers.
      *
      * DSPLY = the output the test asserts on; SETON LR = end.
      *
      * RPG notes: fixed format; D = declarations (S = standalone field:
      * length, type P packed, S zoned, I integer, U unsigned, B binary,
      * and decimals); C = code. L is the value after *LOVAL, H after
      * *HIVAL. Expected: all nines, negative for *LOVAL (0 for unsigned,
      * the type limits for integer). The 63-digit fields show the length
      * and the first and last 31 characters.
     D P18             S             18P 0
     D P19             S             19P 0
     D P30             S             30P 0
     D S25             S             25S 0
     D P63             S             63P 0
     D S63             S             63S 0
     D P319            S             31P 9
     D B90             S              9B 0
     D U5              S              5U 0
     D I20             S             20I 0
     D R               S             80    VARYING
     D M               S             52
      * K01 EVAL P18 = *LOVAL, then *HIVAL
     C                   EVAL      P18 = *LOVAL
     C                   EVAL      R = %CHAR(P18)
     C                   EVAL      M = 'K01L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      P18 = *HIVAL
     C                   EVAL      R = %CHAR(P18)
     C                   EVAL      M = 'K01H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K02 EVAL P19 = *LOVAL, then *HIVAL
     C                   EVAL      P19 = *LOVAL
     C                   EVAL      R = %CHAR(P19)
     C                   EVAL      M = 'K02L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      P19 = *HIVAL
     C                   EVAL      R = %CHAR(P19)
     C                   EVAL      M = 'K02H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K03 EVAL P30 = *LOVAL, then *HIVAL
     C                   EVAL      P30 = *LOVAL
     C                   EVAL      R = %CHAR(P30)
     C                   EVAL      M = 'K03L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      P30 = *HIVAL
     C                   EVAL      R = %CHAR(P30)
     C                   EVAL      M = 'K03H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K04 EVAL S25 = *LOVAL, then *HIVAL
     C                   EVAL      S25 = *LOVAL
     C                   EVAL      R = %CHAR(S25)
     C                   EVAL      M = 'K04L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      S25 = *HIVAL
     C                   EVAL      R = %CHAR(S25)
     C                   EVAL      M = 'K04H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K05 EVAL P63 = *LOVAL, then *HIVAL
     C                   EVAL      P63 = *LOVAL
     C                   EVAL      R = %CHAR(P63)
     C                   EVAL      M = 'K05L len ' + %CHAR(%LEN(R))
     C     M             DSPLY
     C                   EVAL      M = '<' + %SUBST(R:1:31) + '|'
     C     M             DSPLY
     C                   EVAL      M = '|' + %SUBST(R:%LEN(R)-30) + '>'
     C     M             DSPLY
     C                   EVAL      P63 = *HIVAL
     C                   EVAL      R = %CHAR(P63)
     C                   EVAL      M = 'K05H len ' + %CHAR(%LEN(R))
     C     M             DSPLY
     C                   EVAL      M = '<' + %SUBST(R:1:31) + '|'
     C     M             DSPLY
     C                   EVAL      M = '|' + %SUBST(R:%LEN(R)-30) + '>'
     C     M             DSPLY
      * K06 EVAL S63 = *LOVAL, then *HIVAL
     C                   EVAL      S63 = *LOVAL
     C                   EVAL      R = %CHAR(S63)
     C                   EVAL      M = 'K06L len ' + %CHAR(%LEN(R))
     C     M             DSPLY
     C                   EVAL      M = '<' + %SUBST(R:1:31) + '|'
     C     M             DSPLY
     C                   EVAL      M = '|' + %SUBST(R:%LEN(R)-30) + '>'
     C     M             DSPLY
     C                   EVAL      S63 = *HIVAL
     C                   EVAL      R = %CHAR(S63)
     C                   EVAL      M = 'K06H len ' + %CHAR(%LEN(R))
     C     M             DSPLY
     C                   EVAL      M = '<' + %SUBST(R:1:31) + '|'
     C     M             DSPLY
     C                   EVAL      M = '|' + %SUBST(R:%LEN(R)-30) + '>'
     C     M             DSPLY
      * K07 EVAL P319 = *LOVAL, then *HIVAL
     C                   EVAL      P319 = *LOVAL
     C                   EVAL      R = %CHAR(P319)
     C                   EVAL      M = 'K07L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      P319 = *HIVAL
     C                   EVAL      R = %CHAR(P319)
     C                   EVAL      M = 'K07H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K08 EVAL B90 = *LOVAL, then *HIVAL
     C                   EVAL      B90 = *LOVAL
     C                   EVAL      R = %CHAR(B90)
     C                   EVAL      M = 'K08L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      B90 = *HIVAL
     C                   EVAL      R = %CHAR(B90)
     C                   EVAL      M = 'K08H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K09 EVAL U5 = *LOVAL, then *HIVAL
     C                   EVAL      U5 = *LOVAL
     C                   EVAL      R = %CHAR(U5)
     C                   EVAL      M = 'K09L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      U5 = *HIVAL
     C                   EVAL      R = %CHAR(U5)
     C                   EVAL      M = 'K09H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
      * K10 EVAL I20 = *LOVAL, then *HIVAL
     C                   EVAL      I20 = *LOVAL
     C                   EVAL      R = %CHAR(I20)
     C                   EVAL      M = 'K10L <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   EVAL      I20 = *HIVAL
     C                   EVAL      R = %CHAR(I20)
     C                   EVAL      M = 'K10H <' + %SUBST(R:1:%LEN(R))
     C     M             DSPLY
     C                   SETON                                        LR
