      * Indicator variables (type N, *ON or *OFF) in statements that run
      * natively: MOVE of *ON and *OFF, EVAL of a condition, IF on them
      * and on NOT; in the program and in a procedure like RandInt of
      * performance/PERFPROC01, with a local INZ(*ON) set again at every
      * call. Run by NativeRuntimeTest, with the native runtime off and
      * on: the output must be the same (expected values in the
      * comments). RPG notes: fixed format, D = declarations (1N =
      * indicator variable; PR = prototype of a procedure, PI = its
      * interface, VALUE = parameter passed by value), C = code, P ... B /
      * P ... E = start and end of a procedure. EVAL = assignment, MOVE =
      * copy, FOR = loop, RETURN = the value of the procedure, DSPLY =
      * displayed output (what the test checks), SETON LR = end.
     D Flag            S              1N
     D I               S             10I 0
     D T               S             10I 0
     D W               S             40
     DSPAN             PR            10I 0
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
      * SPAN(a, b) = |b - a|, times -1 when a > b, plus 100 at the first
      * call of each pair (its INZ(*ON) local is set again every time):
      * I = 1..4 against 2: SPAN(1:2) = 101, SPAN(2:2) = 100,
      * SPAN(3:2) = 99, SPAN(4:2) = 98, sum 398
     C                   FOR       I = 1 TO 4
     C                   EVAL      T = T + SPAN(I : 2)
     C                   ENDFOR
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
      * Flag set by MOVE and EVAL, read by IF and NOT: 'ON OFF ON'
     C                   MOVE      *ON           Flag
     C                   IF        Flag
     C                   EVAL      W = 'ON'
     C                   ENDIF
     C                   EVAL      Flag = T < 0
     C                   IF        NOT Flag
     C                   EVAL      W = %TRIM(W) + ' OFF'
     C                   ENDIF
     C                   FOR       I = 1 TO 3
     C                   EVAL      Flag = I = 3
     C                   ENDFOR
     C                   IF        Flag
     C                   EVAL      W = %TRIM(W) + ' ON'
     C                   ENDIF
     C     W             DSPLY
      * The indicator variable seen by DSPLY, which the old runtime runs
     C     Flag          DSPLY
     C                   SETON                                        LR
      * The distance from pMin to pMax, negative when pMin > pMax, plus
      * 100 when First is still on (always: it is set at every call)
     PSPAN             B
     DSPAN             PI            10I 0
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
     D Tmp             S             10I 0
     D Neg             S              1N
     D First           S              1N   INZ(*ON)
     D Fattore         S             10I 0
     C                   MOVE      *OFF          Neg
     C                   IF        pMin > pMax
     C                   EVAL      Tmp = pMin
     C                   EVAL      pMin = pMax
     C                   EVAL      pMax = Tmp
     C                   MOVE      *ON           Neg
     C                   ENDIF
     C                   EVAL      Fattore = 1
     C                   IF        Neg
     C                   EVAL      Fattore = -1
     C                   ENDIF
     C                   IF        First
     C                   EVAL      Tmp = 100
     C                   EVAL      First = *OFF
     C                   ENDIF
     C                   RETURN    (pMax - pMin) * Fattore + Tmp
     PSPAN             E
