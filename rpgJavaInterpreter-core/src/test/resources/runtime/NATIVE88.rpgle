      * CALLP of procedures, natively: parameters passed by reference
      * give their new values back to the variables passed. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (S =
      * standalone variable, PR = prototype of a procedure and PI = its
      * parameters, read with it; a parameter without VALUE is passed by
      * reference: what the procedure assigns to it goes back to the
      * caller's variable), C = code, P ... B / P ... E = start and end
      * of a procedure. STATIC = a variable of a procedure that keeps its
      * value from call to call; RETURN = the value the procedure gives.
      * CALLP = call of a procedure; EVAL = assignment; %CHAR = a number
      * as text; + of strings joins them; DO = counted loop; DSPLY =
      * displayed output (what the test checks); SETON LR = end of
      * program.
     DNEXT             PR
     DpIn                             9  0
     DpOut                            9  0
     DHALF             PR
     DpVal                            7  2
     DTWICE            PR             9  0
     DpN                              9  0   VALUE
     DA                S              9  0
     DB                S              9  0
     DD                S              7  2
     DR                S             60    VARYING
      * B = A + 1 at each pass, then A = B: 5 passes from 1 give 6
     C                   EVAL      A = 1
     C                   DO        5
     C                   CALLP     NEXT(A:B)
     C                   EVAL      A = B
     C                   ENDDO
      * D halved twice by HALF: 10.00, 5.00, 2.50
     C                   EVAL      D = 10
     C                   CALLP     HALF(D)
     C                   CALLP     HALF(D)
      * The value TWICE gives is not used by CALLP
     C                   CALLP     TWICE(A)
      * 6 6 2.50 and the 5 calls NEXT counted
     C                   EVAL      R = %CHAR(A) + ' ' + %CHAR(B) + ' ' +
     C                             %CHAR(D)
     C     R             DSPLY
     C                   SETON                                        LR
      * NEXT: pOut = pIn + 1; CNT counts the calls (5), displayed at the
      * fifth call
     PNEXT             B
     DNEXT             PI
     DpIn                             9  0
     DpOut                            9  0
     DCNT              S              5  0   STATIC
     C                   EVAL      pOut = pIn + 1
     C                   EVAL      CNT = CNT + 1
     C                   IF        CNT = 5
     C     CNT           DSPLY
     C                   ENDIF
     PNEXT             E
      * HALF: pVal halved
     PHALF             B
     DHALF             PI
     DpVal                            7  2
     C                   EVAL      pVal = pVal / 2
     PHALF             E
      * TWICE: the double of pN
     PTWICE            B
     DTWICE            PI             9  0
     DpN                              9  0   VALUE
     C                   RETURN    pN * 2
     PTWICE            E
