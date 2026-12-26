      * NATIVE478: what a program called changes in place in the values
      * it receives, when it gives nothing back: a data structure is
      * passed itself, so the caller sees the change, a string is passed
      * as a copy, so it does not. Run by
      * NativeRuntimeTest.callOfAProgramChangingItsParametersInPlace (the
      * same output with the native runtime on and off).
      * RPG notes: see NATIVE473.
     D DS              DS            10
     D  DS1                          10
     D S               S             10    INZ('START')
      * NATJ478 is a Java program the test provides (doping): it changes
      * the values it receives in place and gives back no value
     C                   EVAL      DS1 = 'START'
     C                   CALL      'NATJ478'
     C                   PARM                    DS
     C                   PARM                    S
      * Shows INPLACE
     C     DS1           DSPLY
      * Shows START
     C     S             DSPLY
     C                   SETON                                        LR
