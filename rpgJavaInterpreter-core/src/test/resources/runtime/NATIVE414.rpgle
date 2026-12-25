      * NATIVE414: RETURN of string concatenations in procedures that
      * the old runtime runs. Run by NativeRuntimeTest.returnOfConcat
      * enationsInProceduresTheOldRuntimeRuns, which keeps the
      * statements with KEPT (the calls) on the old runtime: the
      * procedures then run on the old runtime's procedure interpreter,
      * which hands their statements to the native runtime (compiled
      * alone, as a program, because they have a loop). Their RETURN
      * gives a concatenation of literals, a fixed-length string with
      * its trailing blanks, a varying string, %TRIM and a parameter.
      * The test expects the same output on both runtimes, and no
      * statement of the procedures left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; VALUE = parameter passed by
      * value; S = standalone variable; VARYING = string of varying
      * length; INZ = initial value); C = code; P ... B / P ... E =
      * start and end of a procedure. EVAL = assignment; DO = loop with
      * an index; RETURN = the value of the procedure; %TRIM = without
      * leading and trailing blanks; %LEN = length; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DPF               PR            12
     DPV               PR            20    VARYING
     D T                              5    VALUE VARYING
     DKEPT1            S             12
     DKEPT2            S             20    VARYING
     DR                S             80    VARYING
      * Expected: [a[xy  ]b    ] [<x> T z|] 8
     C                   EVAL      KEPT1 = PF()
     C                   EVAL      KEPT2 = PV(' T ')
     C                   EVAL      R = '[' + KEPT1 + '] [' + KEPT2 + '] ' +
     C                                 %CHAR(%LEN(KEPT2))
     C     R             DSPLY
     C                   SETON                                        LR
      * PF: a literal, a fixed-length string of 4 and a literal
     PPF               B
     DPF               PI            12
     DW                S              4    INZ('xy')
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    'a[' + W + ']b'
     PPF               E
      * PV: %TRIM of a varying string, the parameter, a literal
     PPV               B
     DPV               PI            20    VARYING
     D T                              5    VALUE VARYING
     DV                S             10    VARYING INZ(' <x> ')
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    %TRIM(V) + T + 'z|'
     PPV               E
