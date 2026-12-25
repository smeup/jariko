      * SUBST of more characters than the value has, into a field of a
      * data structure: the native runtime hands the statement to the old
      * one, which fails. Run by NativeRuntimeTest, which expects the same
      * error with the native runtime off and on. RPG notes: fixed format,
      * D = declarations (DS = data structure, FROM and TO the positions of
      * its field F1), C = code; N SUBST S:P R = N characters of S from P
      * over the start of R; FOR = loop; SETON LR = end of program.
     DDS1              DS
     D F1                      1      6
     DS                S              6    INZ('aabbcc')
     DN                S              3  0
     C                   FOR       N = 1 TO 3
     C                   ENDFOR
     C     4             SUBST     S:5           F1
     C                   SETON                                        LR
