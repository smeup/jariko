      * NATIVE201: MOVE of 'A.' into a number of the program, inside
      * a procedure that runs natively: '.' gives no digit, so the
      * old runtime fails (decimal data error), and so
      * must the native one, with the same error. Run by
      * NativeRuntimeTest.moveOfLettersIntoProgramNumberInProcedure.
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE194 (MOVE).
     DI                S              5  0 INZ(123)
     DMV               PR
     C                   CALLP     MV()
     C     I             DSPLY
     C                   SETON                                        LR
      * MV: MOVE of the string 'A.' into the number I of the program
     PMV               B
     DMV               PI
     DS                S              2    INZ('A.')
     C                   MOVE      S             I
     PMV               E
