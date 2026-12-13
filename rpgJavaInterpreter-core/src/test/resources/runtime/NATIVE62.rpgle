      * EVAL of a value longer than a field declared with a length and A
      * (CharacterType): jariko refuses it (IBM i would cut it). Run by
      * NativeRuntimeTest, which expects the same error with the native
      * runtime off and on. RPG notes: fixed format, D = declarations (DS =
      * data structure, CA its field of 5 characters), C = code, EVAL =
      * assignment, FOR = loop, SETON LR = end of program.
     DDS2              DS
     D CA                             5A
     DN                S              3  0
     C                   FOR       N = 1 TO 3
     C                   ENDFOR
     C                   EVAL      CA = 'ABCDEFG'
     C                   SETON                                        LR
