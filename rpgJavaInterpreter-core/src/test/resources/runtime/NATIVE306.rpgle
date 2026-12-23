      * NATIVE306: MOVEL(P) into a structure assigned a longer string
      * (EVAL SHT = LNG of a 20-character string: the structure keeps
      * its 4 characters, the string is cut, jariko issue 998) of a
      * string longer than the structure: the string is cut to it
      * too, S1 is 'abcd' (before issue 998 the old runtime failed).
      * Run by NativeRuntimeTest.wholeStructureMoveOfALongerString,
      * which expects the same output on both runtimes and no
      * statement left to the old runtime.
      * 
      * RPG notes: see NATIVE303 and NATIVE304. N only gives the
      * native runtime a variable of its own (it runs only programs
      * that have one).
     DLNG              S             20    INZ('long')
     DSHT              DS
     D  S1                            4
     DN                S              5  0
     C                   EVAL      N = 1
     C                   EVAL      SHT = LNG
     C                   MOVEL(P)  'abcdefgh'    SHT
     C     S1            DSPLY
     C                   SETON                                        LR
