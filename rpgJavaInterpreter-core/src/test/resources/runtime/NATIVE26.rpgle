      * STATIC data of a procedure the native runtime runs: kept from
      * call to call, set to its INZ once, shared with the calls the old
      * runtime makes (here from an IF comparing strings, which stays on
      * the old runtime), as Init and Seed in RandNext of
      * performance/PERFPROC01. Run by NativeRuntimeTest, with the native
      * runtime off and on: the output must be the same (expected values
      * in the comments). RPG notes: fixed format, D = declarations
      * (STATIC = kept between calls, 1N = indicator variable; PR =
      * prototype of a procedure, PI = its interface), C = code, P ... B
      * / P ... E = start and end of a procedure. EVAL = assignment, FOR
      * = loop, RETURN = the value of the procedure, DSPLY = displayed
      * output (what the test checks), SETON LR = end.
     D I               S             10I 0
     D T               S             10I 0
     D W               S             40
     DNEXT             PR            10I 0
      * NEXT starts from 10 at its first call, then adds 1: 10 + 11 + 12
      * = 33
     C                   FOR       I = 1 TO 3
     C                   EVAL      T = T + NEXT()
     C                   ENDFOR
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
      * A call the old runtime makes: 13
     C                   IF        %CHAR(NEXT()) = '13'
     C                   EVAL      W = 'OLD 13'
     C                   ENDIF
     C     W             DSPLY
      * Native calls again, after it: 14 + 15 = 29
     C                   EVAL      T = 0
     C                   FOR       I = 1 TO 2
     C                   EVAL      T = T + NEXT()
     C                   ENDFOR
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
     C                   SETON                                        LR
      * 10 at the first call, then the previous value plus 1
     PNEXT             B
     DNEXT             PI            10I 0
     D Seed            S             10I 0 STATIC
     D Init            S              1N   STATIC INZ(*OFF)
     C                   IF        NOT Init
     C                   EVAL      Seed = 10
     C                   EVAL      Init = *ON
     C                   ELSE
     C                   EVAL      Seed = Seed + 1
     C                   ENDIF
     C                   RETURN    Seed
     PNEXT             E
