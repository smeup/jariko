      * NATIVE199: MOVE of a string that holds letters into a numeric
      * local of a procedure that runs natively. Run by NativeRuntimeTest.
      * moveOfLettersIntoLocalOfNativeProcedure, which expects the same
      * error on both runtimes.
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE194 (MOVE).
     DR                S             20    VARYING
     DMV               PR            20    VARYING
     C                   EVAL      R = MV()
     C     R             DSPLY
     C                   SETON                                        LR
      * MV(): N gets the characters of S on its right: not digits
     PMV               B
     DMV               PI            20    VARYING
     DN                S              5  2
     DS                S              4    INZ('AB.C')
     C                   MOVE      S             N
     C                   RETURN    %CHAR(N)
     PMV               E
