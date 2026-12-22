      * NATIVE405: RETURN of a variable in procedures that the old
      * runtime runs. Run by NativeRuntimeTest.returnInProceduresTheOld
      * RuntimeRuns, which keeps the two statements with KEPT (the calls
      * of P and Q) on the old runtime: P and Q then run on the old
      * runtime's procedure interpreter, which hands their statements to
      * the native runtime (compiled alone, as a program, because they
      * have a loop); their RETURN gives the value of a variable.
      * The test expects the same output on both runtimes, and no
      * statement of P or Q left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; VALUE = parameter passed by
      * value; S = standalone variable; VARYING = string of varying
      * length); C = code; P ... B / P ... E = start and end of a
      * procedure. EVAL = assignment; DO = loop with an index; RETURN =
      * the value of the procedure; %CHAR = number as text; %TRIM =
      * without blanks around; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DP                PR             5  0
     D N                              3  0 VALUE
     DQ                PR            10
     DKEPTN            S              5  0
     DKEPTS            S             10
     DR                S             30    VARYING
      * Expected: 10 [ababab    ] (1+2+3+4, and 'ab' three times)
     C                   EVAL      KEPTN = P(4)
     C                   EVAL      KEPTS = Q()
     C                   EVAL      R = %CHAR(KEPTN) + ' [' + KEPTS + ']'
     C     R             DSPLY
     C                   SETON                                        LR
      * P: the sum of 1 to N, returned from the variable S
     PP                B
     DP                PI             5  0
     D N                              3  0 VALUE
     DS                S              5  0
     DI                S              3  0
     C     1             DO        N             I
     C                   EVAL      S = S + I
     C                   ENDDO
     C                   RETURN    S
     PP                E
      * Q: 'ab' three times, returned from the string variable T
     PQ                B
     DQ                PI            10
     DT                S             10
     DI                S              3  0
     C     1             DO        3             I
     C                   EVAL      T = %TRIM(T) + 'ab'
     C                   ENDDO
     C                   RETURN    T
     PQ                E
