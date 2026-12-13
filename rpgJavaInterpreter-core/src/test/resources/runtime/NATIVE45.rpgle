      * SUBST of more characters than the value has: the same error on the
      * old and the native runtime (NativeRuntimeTest). RPG notes: see
      * NATIVE44.rpgle; FOR = loop, so that the program runs natively.
     DS                S              6    INZ('aabbcc')
     DX                S              6
     DN                S              3  0
     C                   FOR       N = 1 TO 3
     C                   ENDFOR
     C     4             SUBST     S:5           X
     C                   SETON                                        LR
