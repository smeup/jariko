      * Indicators, natively. Run by NativeRuntimeTest, with the native
      * runtime off and on: the output must be the same. RPG notes: fixed
      * format, D = declarations; C = code. *INxx = indicator xx, a boolean
      * (*ON / *OFF, displayed 1 / 0); *IN(I) = indicator number I; an
      * indicator in columns 10-11 of a C line runs that line only when the
      * indicator is on. SETON / SETOFF = switch indicators on / off; EVAL
      * = assignment; IF = condition; %CHAR = as a string; + of strings
      * joins them; FOR = loop; DSPLY = displayed output (what the test
      * checks); *INLR = *ON ends the program.
     DI                S              3  0
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * Read in conditions: 50 on, 51 off, then by number: [1 0 Y]
     C                   SETON                                        50
     C                   SETOFF                                       51
     C                   EVAL      R = %CHAR(*IN50) + ' ' + %CHAR(*IN51)
     C                   IF        *IN50 AND NOT *IN51
     C                   EVAL      R = R + ' Y'
     C                   ENDIF
     C     R             DSPLY
      * Assigned from conditions, by name and by number: [0 1 1]
     C                   EVAL      *IN50 = K > 5
     C                   EVAL      I = 50 + K
     C                   EVAL      *IN(I) = K < 5
     C                   EVAL      R = %CHAR(*IN50) + ' ' + %CHAR(*IN(I))
     C                   EVAL      R = R + ' ' + %CHAR(*IN(50 + K))
     C     R             DSPLY
      * A line conditioned by an indicator set by EVAL: ON on pass 1
     C                   EVAL      *IN60 = K = 1
     C                   EVAL      R = 'OFF'
     C   60              EVAL      R = 'ON'
     C     R             DSPLY
     C                   EVAL      *IN52 = *OFF
     C                   ENDFOR
     C                   EVAL      *INLR = *ON
