      * NATIVE260: a program variable passed to a procedure that also
      * reads or changes it (EVAL Y = P(X)), run by
      * NativeRuntimeTest.callsReachingTheirArguments, which expects
      * the same output on both runtimes and checks which statements
      * run on the old runtime. The old runtime reads X where it is,
      * from left to right: as an argument just before the call, after
      * the call when it comes after it (Y = CH(X) + X sees the X that
      * CH changed). The native runtime makes the calls first: it runs
      * them natively only when each X is read at the same point of
      * the calls; Y = X + CH(X) (X read before CH by the old runtime,
      * after it by the native one) stays on the old runtime.
      * RD returns its parameter plus X; CH adds 1 to X and returns its
      * parameter * 2; CY changes Y (the target) and returns its
      * parameter + 1; RC is recursive and returns X plus its parameter.
      * BR takes its parameter by reference, SR a string: their calls
      * stay on the old runtime; CO takes it as CONST (native, read
      * before the call as VALUE is). PQ has a local X and calls RD with it (RD
      * reads the X of the program); RP also (native; on the old runtime when
      * the test keeps its CALLP there).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 0 = a number of 7 digits, none decimal; INZ =
      * initial value), C = code. DO n K ... ENDDO = loop with K from 1
      * to n; DOW c ... ENDDO = loop while c is true; IF/ELSE/ENDIF;
      * EVAL = assignment; %CHAR = number as text; DSPLY = displayed
      * output (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, a parameter line below them:
      * VALUE = passed by value, CONST = read-only, none = by reference;
      * RETURN = its value, CALLP = call of a procedure).
     DX                S              7  0
     DY                S              7  0
     DK                S              7  0
     DA                S              7  0
     DB                S              7  0
     DC                S              7  0
     DD                S              7  0
     DE                S              7  0
     DF                S              7  0
     DG                S              1
     DH                S              7  0
     DS                S             10    INZ('AB')
     DR                S            100    VARYING
     DRD               PR             7  0
     DpN                              7  0 VALUE
     DCH               PR             7  0
     DpN                              7  0 VALUE
     DCY               PR             7  0
     DpN                              7  0 VALUE
     DRC               PR             7  0
     DpN                              7  0 VALUE
     DBR               PR             7  0
     DpN                              7  0
     DCO               PR             7  0
     DpN                              7  0 CONST
     DSR               PR            20    VARYING
     DpS                             10    VALUE
     DPQ               PR             7  0
     DpN                              7  0 VALUE
     DRP               PR
     DNOP              PR
      * In a loop, all native. With X = K at start (K = 1, 2, 3):
      * A = 2K, B = 2K (X = K+1), C = 3K+4 (X = K+2), D = K+3 (CY sets
      * Y to 77, the EVAL then writes K+3), E = 3K+7 (X = K+3),
      * F = 4K+12 (X = K+4), G = T when K+3 > 4 (X = K+5), H = 2K+10
     C     1             DO        3             K
     C                   EVAL      X = K
     C                   EVAL      Y = RD(X)
     C                   EVAL      A = Y
     C                   EVAL      Y = CH(X)
     C                   EVAL      B = Y
     C                   EVAL      Y = CH(X) + X
     C                   EVAL      C = Y
     C                   EVAL      Y = CY(X)
     C                   EVAL      D = Y
     C                   EVAL      Y = RD(CH(X))
     C                   EVAL      E = Y
     C                   EVAL      Y = RD(X) + CH(X)
     C                   EVAL      F = Y
     C                   IF        CH(X) - X > 4
     C                   EVAL      G = 'T'
     C                   ELSE
     C                   EVAL      G = 'F'
     C                   ENDIF
     C                   EVAL      Y = RC(X)
     C                   EVAL      H = Y
     C                   EVAL      R = %CHAR(A) + ' ' + %CHAR(B) + ' '
     C                             + %CHAR(C) + ' ' + %CHAR(D) + ' '
     C                             + %CHAR(E) + ' ' + %CHAR(F) + ' ' + G
     C                             + ' ' + %CHAR(H) + ' ' + %CHAR(X)
     C     R             DSPLY
     C                   ENDDO
      * DOW with calls in its condition: RD(X) < 10 ends with X = 6;
      * CH(X - A) < X - A + 9 (X read after CH too) runs 10 times,
      * X ends at 17
     C                   EVAL      X = 0
     C                   DOW       RD(X) < 10
     C                   EVAL      X = X + 3
     C                   ENDDO
     C                   EVAL      A = X
     C                   EVAL      Y = 0
     C                   DOW       CH(X - A) < X - A + 9
     C                   EVAL      Y = Y + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(A) + ' ' + %CHAR(Y) + ' '
     C                             + %CHAR(X)
     C     R             DSPLY
      * PQ with its local X (100): RD(100) + the X of the program (5)
     C                   EVAL      X = 5
     C                   EVAL      Y = PQ(X)
     C                   EVAL      R = %CHAR(Y)
     C     R             DSPLY
      * On the old runtime: X read before CH changes it (5 + 10 = 15,
      * X = 6), X read before CH inside the arguments of RD (6 + 2 +
      * 7 = 15, X = 7), X += CH(0) (8 + 0: the X CH wrote is lost), a
      * string (S + 'AB'); natively: by reference (BR: (7 + 1) + 7, then
      * X = 8 given back), CONST (8 + 8)
     C                   EVAL      Y = X + CH(X)
     C                   EVAL      A = Y
     C                   EVAL      Y = RD(X + CH(1))
     C                   EVAL      B = Y
     C                   EVAL      Y = BR(X)
     C                   EVAL      C = Y
     C                   EVAL      Y = CO(X)
     C                   EVAL      D = Y
     C                   EVAL      X += CH(0)
     C                   EVAL      R = SR(S)
     C                   EVAL      R = %CHAR(A) + ' ' + %CHAR(B) + ' '
     C                             + %CHAR(C) + ' ' + %CHAR(D) + ' '
     C                             + %CHAR(X) + ' ' + R
     C     R             DSPLY
      * RP (old runtime with the hook): RD(50) + the X of the program (8)
     C                   CALLP     RP()
     C     R             DSPLY
     C                   SETON                                        LR
      * RD: its parameter plus X
     PRD               B
     DRD               PI             7  0
     DpN                              7  0 VALUE
     C                   RETURN    pN + X
     PRD               E
      * CH: adds 1 to X, returns its parameter * 2
     PCH               B
     DCH               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      X = X + 1
     C                   RETURN    pN * 2
     PCH               E
      * CY: changes Y (77), returns its parameter + 1
     PCY               B
     DCY               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      Y = 77
     C                   RETURN    pN + 1
     PCY               E
      * RC: X plus its parameter, adding 1 at each call of itself
     PRC               B
     DRC               PI             7  0
     DpN                              7  0 VALUE
     C                   IF        pN <= 0
     C                   RETURN    X
     C                   ENDIF
     C                   RETURN    RC(pN - 1) + 1
     PRC               E
      * BR: by reference, adds 1 to its parameter, returns it plus X
     PBR               B
     DBR               PI             7  0
     DpN                              7  0
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN + X
     PBR               E
      * CO: CONST, returns its parameter plus X
     PCO               B
     DCO               PI             7  0
     DpN                              7  0 CONST
     C                   RETURN    pN + X
     PCO               E
      * SR: a string, returns it trimmed followed by S
     PSR               B
     DSR               PI            20    VARYING
     DpS                             10    VALUE
     C                   RETURN    %TRIM(pS) + S
     PSR               E
      * PQ: a local X (100) passed to RD; returns RD(100)
     PPQ               B
     DPQ               PI             7  0
     DpN                              7  0 VALUE
     DX                S              7  0 INZ(100)
     C                   RETURN    RD(X)
     PPQ               E
      * RP: a local X (50) passed to RD; R of the program gets the value. NOP,
      * called by CALLP, does nothing: with the test hook keeping CALLP inside
      * procedures on the old runtime, RP runs there
     PRP               B
     DRP               PI
     DX                S              7  0 INZ(50)
     DJ                S              7  0
     C                   EVAL      J = RD(X)
     C                   EVAL      R = %CHAR(J)
     C                   CALLP     NOP()
     PRP               E
     PNOP              B
     DNOP              PI
     PNOP              E
