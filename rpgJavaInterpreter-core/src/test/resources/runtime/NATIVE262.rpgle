      * NATIVE262: CALLP of a procedure that also reads or changes
      * the variable passed to it, run by
      * NativeRuntimeTest.callPReachingItsArguments, which expects
      * the same output on both runtimes and checks which statements
      * run on the old runtime. Both runtimes read the arguments
      * before the call. A parameter passed by reference (no VALUE)
      * gives its value back to the variable after the call only
      * when the procedure changed the parameter, over what the
      * procedure wrote to the variable itself.
      * AV adds its parameter (by value) to X; AR adds 100 to X and
      * 1 to its parameter (X gets the parameter back); XR adds 100
      * to X and leaves its parameter alone (X keeps 100 more); SR
      * adds 100 to X and sets its parameter to X; RR adds 1 to its
      * parameter and copies X to Y (the X before the copy back);
      * TW adds 1 to its first and 10 to its second parameter, both
      * by reference. Stay on the old runtime: SS (a string the
      * procedure reads), FR (a field by reference the procedure
      * writes), FV (a field by value, F2 written over F1) is native.
      * RP has its own X and calls AR with it (on the old runtime when the test
      * keeps its CALLP of NOP there).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 0 = a number of 7 digits, none decimal; DS = data
      * structure, fields by from-to positions), C = code. EVAL =
      * assignment; %CHAR = number as text; DSPLY = displayed output
      * (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, a parameter line below them:
      * VALUE = passed by value, none = by reference; CALLP = call).
     DX                S              7  0
     DY                S              7  0
     DS                S             10    INZ('AB')
     DR                S            100    VARYING
     DDS1              DS
     D F1                      1      5  0
     D F2                      1      5  0
     DAV               PR
     DpN                              7  0 VALUE
     DAR               PR
     DpN                              7  0
     DXR               PR
     DpN                              7  0
     DSR               PR
     DpN                              7  0
     DRR               PR
     DpN                              7  0
     DTW               PR
     DpA                              7  0
     DpB                              7  0
     DSS               PR
     DpS                             10    VALUE
     DFR               PR
     DpN                              5  0
     DFV               PR
     DpN                              5  0 VALUE
     DRP               PR
     DNOP              PR
      * Native: AV (5 + 5 = 10), AR (X = 11: the 110 AR wrote is
      * lost), XR (111), SR (211), RR (Y = 211, X = 212), TW (213
      * then 222: the second parameter comes back last), FV (F1 =
      * 7 + 7 + 100 = 114)
     C                   EVAL      X = 5
     C                   CALLP     AV(X)
     C                   EVAL      R = %CHAR(X)
     C                   CALLP     AR(X)
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   CALLP     XR(X)
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   CALLP     SR(X)
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C                   CALLP     RR(X)
     C                   EVAL      R = R + ' ' + %CHAR(Y) + ' ' + %CHAR(X)
     C                   CALLP     TW(X:X)
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C     R             DSPLY
     C                   EVAL      F1 = 7
     C                   CALLP     FV(F1)
     C                   EVAL      R = %CHAR(F1)
     C     R             DSPLY
      * On the old runtime: SS (S + S: ABAB and the 8 blanks of S,
      * which the VARYING R keeps, issue #896), FR (F1 = 114 + 100
      * written by FR; its parameter, unchanged, does not come back.
      * A changed one would go back into DS1, issue #957: a field
      * passed by reference stays on the old runtime)
     C                   CALLP     SS(S)
     C                   CALLP     FR(F1)
     C                   EVAL      R = R + ' ' + %CHAR(F1)
     C     R             DSPLY
      * RP: its own X (50) to AR, which adds 100 to the X of the
      * program (222 + 100) and 1 to RP's X (51)
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C     R             DSPLY
     C                   SETON                                        LR
      * AV: adds its parameter (by value) to X
     PAV               B
     DAV               PI
     DpN                              7  0 VALUE
     C                   EVAL      X = X + pN
     PAV               E
      * AR: adds 100 to X and 1 to its parameter
     PAR               B
     DAR               PI
     DpN                              7  0
     C                   EVAL      X = X + 100
     C                   EVAL      pN = pN + 1
     PAR               E
      * XR: adds 100 to X, its parameter read but unchanged
     PXR               B
     DXR               PI
     DpN                              7  0
     C                   EVAL      X = X + 100 + pN * 0
     PXR               E
      * SR: adds 100 to X, then sets its parameter to X
     PSR               B
     DSR               PI
     DpN                              7  0
     C                   EVAL      X = X + 100
     C                   EVAL      pN = X
     PSR               E
      * RR: adds 1 to its parameter, copies X to Y
     PRR               B
     DRR               PI
     DpN                              7  0
     C                   EVAL      pN = pN + 1
     C                   EVAL      Y = X
     PRR               E
      * TW: adds 1 to its first, 10 to its second parameter
     PTW               B
     DTW               PI
     DpA                              7  0
     DpB                              7  0
     C                   EVAL      pA = pA + 1
     C                   EVAL      pB = pB + 10
     PTW               E
      * SS: R gets its parameter trimmed followed by S
     PSS               B
     DSS               PI
     DpS                             10    VALUE
     C                   EVAL      R = %TRIM(pS) + S
     PSS               E
      * FR: adds 100 to F2 (the positions of F1), its parameter
      * unchanged
     PFR               B
     DFR               PI
     DpN                              5  0
     C                   EVAL      F2 = F2 + 100
     PFR               E
      * FV: adds 100 to F2 plus its parameter (by value)
     PFV               B
     DFV               PI
     DpN                              5  0 VALUE
     C                   EVAL      F2 = F2 + 100 + pN
     PFV               E
      * RP: its own X (50) passed to AR; R gets it after the call. NOP, called
      * by CALLP, does nothing (see the header)
     PRP               B
     DRP               PI
     DX                S              7  0 INZ(50)
     C                   CALLP     AR(X)
     C                   EVAL      R = %CHAR(X)
     C                   CALLP     NOP()
     PRP               E
     PNOP              B
     DNOP              PI
     PNOP              E
