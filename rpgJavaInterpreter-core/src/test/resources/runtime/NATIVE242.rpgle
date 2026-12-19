      * NATIVE242: EVAL into a numeric variable of the program, from a
      * procedure, with a division inside a larger expression, whose
      * result is too long for the variable (5 0 receiving 333334).
      * Run by NativeRuntimeTest.evalNestedDivisionIntoShortProgram
      * VariableFromProcedure, which expects the same error on both
      * runtimes (the old assignment refuses the value).
      *
      * RPG notes: D = declarations (S = standalone variable; 5 0 = a
      * number of 5 digits with no decimals; PR = prototype of a
      * procedure, PI = its interface), C = code; P ... B and P ... E =
      * start and end of a procedure; EVAL = assignment; RETURN = the
      * value of the procedure; DSPLY = displayed output; SETON LR =
      * end of program.
     DB                S              5  0 INZ(1000)
     DC                S              5  0 INZ(3)
     DM                S              5  0
     DJ                S              5  0
     DP1               PR             5  0
      * P1 works with a small B, then fails with a big one
     C                   EVAL      B = 10
     C                   EVAL      J = P1()
     C     J             DSPLY
     C     M             DSPLY
     C                   EVAL      B = 1000
     C                   EVAL      J = P1()
     C     J             DSPLY
     C                   SETON                                        LR
      * P1: M = B * B / C + 1 into M (5 0) of the program
     PP1               B
     DP1               PI             5  0
     C                   EVAL      M = B * B / C + 1
     C                   RETURN    M
     PP1               E
