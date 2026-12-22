      * NATIVE423: EVAL, CLEAR, Z-ADD and ADD into array elements of the
      * program in a procedure that the old runtime runs. Run by NativeR
      * untimeTest.programElementTargetsInProceduresTheOldRuntimeRuns,
      * which keeps the statement with KEPT (the call of PL) on the old
      * runtime: PL then runs on the old runtime's procedure
      * interpreter, which hands its statements to the native runtime
      * (compiled alone, as a program, because it has a loop). NUM and
      * DAE are arrays of the program: natively their elements are
      * written in its symbol table, as the old runtime writes them. The
      * test expects the same output on both runtimes and no statement
      * of PL left to the old one.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; S = standalone variable; DIM =
      * array; DS = data structure, its fields below it; INZ = initial
      * value); C = code; P ... B / P ... E = start and end of a
      * procedure. EVAL = assignment (+= adds); DO = loop with an index;
      * CLEAR = reset to zero; Z-ADD = assignment of a number; ADD
      * without factor 1 = add to the result field; RETURN = the value
      * of the procedure; %CHAR = the number as a string; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DNUM              S              3  0 DIM(3)
     DDA               DS
     D DAE                            5  2 DIM(2)
     DKEPT1            S              7  0
     DR                S             60    VARYING
     DPL               PR             7  0
      * Expected: 45 15 0 30 8.50 2.25
     C                   EVAL      KEPT1 = PL()
     C                   EVAL      R = %CHAR(KEPT1) + ' ' + %CHAR(NUM(1)) + ' '
     C                   EVAL      R = R + %CHAR(NUM(2)) + ' ' + %CHAR(NUM(3))
     C                   EVAL      R = R + ' ' + %CHAR(DAE(2)) + ' '
     C                   EVAL      R = R + %CHAR(DAE(1))
     C     R             DSPLY
     C                   SETON                                        LR
      * PL: NUM is 10 20 30, then NUM(1) 15, NUM(2) 0, DAE(2) 7.00 then
      * 8.50, DAE(1) 2.25; it gives 15 + 0 + 30 = 45
     PPL               B
     DPL               PI             7  0
     DI                S              3  0
     C     1             DO        3             I
     C                   EVAL      NUM(I) = I * 10
     C                   ENDDO
     C                   EVAL      NUM(1) += 5
     C                   CLEAR                   NUM(2)
     C                   Z-ADD     7             DAE(2)
     C                   ADD       1.5           DAE(2)
     C                   EVAL      DAE(1) = 2.25
     C                   RETURN    NUM(1) + NUM(2) + NUM(3)
     PPL               E
