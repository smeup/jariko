      * An error in a procedure that the native runtime runs itself: the
      * division by zero in DIVBY fails with the same error as on the old
      * runtime. Run by NativeRuntimeTest (errorInNativeProcedure).
      * RPG notes: see NATIVE16. The loop calls DIVBY(2), DIVBY(1) and
      * DIVBY(0): the third call fails, the DSPLY is never reached.
     D I               S             10I 0
     D T               S             10I 0
     DDIVBY            PR            10I 0
     D pN                            10I 0 VALUE
     C                   FOR       I = 2 DOWNTO 0
     C                   EVAL      T = T + DIVBY(I)
     C                   ENDFOR
     C     T             DSPLY
     C                   SETON                                        LR
      * 100 divided by pN
     PDIVBY            B
     DDIVBY            PI            10I 0
     D pN                            10I 0 VALUE
     D R               S             10I 0
     C                   EVAL      R = 100 / pN
     C                   RETURN    R
     PDIVBY            E
