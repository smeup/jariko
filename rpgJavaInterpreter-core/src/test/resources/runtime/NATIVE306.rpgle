      * NATIVE306: MOVEL(P) into a structure that holds a longer
      * storage (EVAL SHT = LNG of a 20-character string: the old
      * runtime completes a shorter string with blanks but does not
      * cut a longer one) of a string longer than the structure but
      * shorter than that storage: the old runtime fails (it blanks
      * as many characters as the structure has, then keeps those
      * after the string). Run by
      * NativeRuntimeTest.wholeStructureMoveFailing, which expects the
      * same error on both runtimes.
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
