      * EVAL of a value longer than a field declared with a length and A
      * (CharacterType): the value is cut to the field, as on IBM i
      * (issue #881), and a shorter one is padded with blanks. Run by
      * NativeRuntimeTest, which expects [ABCDE] then [XY   ] with the
      * native runtime off and on. RPG notes: fixed format, D =
      * declarations (DS = data structure, CA its field of 5 characters),
      * C = code, EVAL = assignment, FOR = loop, DSPLY = the output,
      * SETON LR = end of program.
     DDS2              DS
     D CA                             5A
     DN                S              3  0
     DR                S              9
     C                   FOR       N = 1 TO 2
     C                   IF        N = 1
     C                   EVAL      CA = 'ABCDEFG'
     C                   ELSE
     C                   EVAL      CA = 'XY'
     C                   ENDIF
     C                   EVAL      R = '[' + CA + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
