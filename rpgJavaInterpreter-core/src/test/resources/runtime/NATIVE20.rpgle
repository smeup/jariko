      * %SUBST with a start of 0, in a loop that runs natively: the same
      * error on both runtimes. Run by NativeRuntimeTest (substOutOfRange).
      * RPG notes: see NATIVE19; %SUBST(S : I : 2) = 2 characters of S
      * from position I. The loop goes from 2 down to 0: the third %SUBST
      * fails.
     D S               S             10    INZ('ABCDEFGHIJ')
     D I               S              3  0
     D W               S              5
     C                   FOR       I = 2 DOWNTO 0
     C                   EVAL      W = %SUBST(S : I : 2)
     C                   ENDFOR
     C     W             DSPLY
     C                   SETON                                        LR
