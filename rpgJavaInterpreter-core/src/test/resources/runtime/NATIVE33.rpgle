      * A parameter that is not passed: NativeRuntimeTest runs this
      * program without parameters, so P has no value, and reading it
      * fails with the same error ("Void value for P") on the old and
      * the native runtime. RPG notes: fixed format, D = declarations,
      * C = code; *ENTRY PLIST / PARM = the parameters of the program;
      * IF/ENDIF, FOR = loop, DSPLY = displayed output, SETON LR = end.
     D P               S             10
     D I               S             10I 0
     D N               S             10I 0
     C     *ENTRY        PLIST
     C                   PARM                    P
      * A native loop, so that the program runs natively
     C                   FOR       I = 1 TO 3
     C                   EVAL      N = N + I
     C                   ENDFOR
      * P is read here: the error
     C                   IF        P = 'A'
     C     'A'           DSPLY
     C                   ENDIF
     C                   SETON                                        LR
