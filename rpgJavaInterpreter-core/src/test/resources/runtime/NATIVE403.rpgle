      * NATIVE403: DSPLY of indicator variables, and a program ended by
      * RETURN in its main program. Run by NativeRuntimeTest.
      * returnInTheMainProgram, which expects the same output on both
      * runtimes and no statement of NATIVE403 or of NATIVE404 left to
      * the old runtime.
      * NATIVE403 shows two indicator variables, then calls NATIVE404
      * twice: NATIVE404 ends with RETURN, which turns on its RT
      * indicator, so its variables are kept for the next call.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; N = indicator variable, '1' on and '0' off; INZ =
      * initial value; VARYING = string of varying length); C = code.
      * EVAL = assignment; *ON/*OFF = indicator values; DSPLY = the
      * output the test asserts on (an indicator variable shows 1 or
      * 0); CALL/PARM = call of another program, passing a variable;
      * SETON LR = end of program.
     DPGM              S             17    INZ('runtime/NATIVE404')
     DF                S              1N
     DG                S              1N   INZ(*ON)
     DMsg              S             30
      * Indicator variables, changed natively before each DSPLY.
      * Expected: 1, 1, 0
     C                   EVAL      F = *ON
     C     F             DSPLY
     C     G             DSPLY
     C                   EVAL      G = *OFF
     C     G             DSPLY
      * Two calls of NATIVE404: its counter is kept between them.
      * Expected: STOP AT 3 CALL 1, STOP AT 3 CALL 2
     C                   CALL      PGM
     C                   PARM                    Msg
     C     Msg           DSPLY
     C                   CALL      PGM
     C                   PARM                    Msg
     C     Msg           DSPLY
     C                   SETON                                        LR
