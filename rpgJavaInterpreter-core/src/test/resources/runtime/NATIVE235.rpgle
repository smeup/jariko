      * NATIVE235: EVAL ARR(I) += x into elements of string arrays,
      * natively. Run by NativeRuntimeTest.evalPlusIntoStringElements,
      * which checks the same output on both runtimes and that no
      * statement is handed to the old runtime but the CALLP of P3.
      * As in the old runtime, ARR(I) += x is the assignment of
      * ARR(I) + x: a fixed element keeps its trailing blanks, so the
      * text added is lost when the element is full (FA); a varying
      * element (VA) loses its trailing blanks before the text is added;
      * the result is then cut to the length of the element (5).
      * The main program then calls P1, which declares a local I and
      * calls P2 in an expression: P2 adds '!' to VA(I) with the I of
      * the program (3), not the local of P1 (1). P3 does the same
      * through CALLP: P3 runs on the old runtime (CALLP inside a
      * procedure is not native), which compiles it alone, with P2.
      *
      * RPG notes: fixed format, D = declarations (DS = data structure,
      * FLD is an array field of it; DIM(n) = array of n elements; 5 =
      * a string of 5 characters, padded with blanks; VARYING = a string
      * of up to 5 characters, like a Java String), C = code. DO n K ...
      * ENDDO = loop with K from 1 to n; EVAL = assignment; + joins
      * strings; DSPLY = displayed output (what the test checks);
      * SETON LR = end. Procedures: see NATIVE143.
     D DS1             DS
     D  FLD                           4    DIM(2)
     DFA               S              5    DIM(3)
     DVA               S              5    DIM(3) VARYING
     DS                S              3    INZ('Z ')
     DI                S              5  0 INZ(3)
     DK                S              5  0
     DJ                S              5  0
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C                   EVAL      FA(1) = 'AB'
     C                   EVAL      FLD(1) = 'X'
     C                   EVAL      VA(1) = 'AB'
     C                   EVAL      VA(2) = 'X  '
     C     1             DO        2             K
      * A literal, a variable with a blank, another element
     C                   EVAL      FA(K) += 'C'
     C                   EVAL      FA(K + 1) += S
     C                   EVAL      VA(K) += 'C'
     C                   EVAL      VA(K + 1) += S
     C                   EVAL      VA(I) += VA(1)
     C                   EVAL      FLD(K) += 'Q'
     C                   EVAL      FLD(2) += VA(2)
     C                   EVAL      R = '[' + FA(1) + '][' + FA(2) + ']['
     C                             + FA(3) + '][' + VA(1) + ']['
     C                             + VA(2) + '][' + VA(3) + ']['
     C                             + FLD(1) + '][' + FLD(2) + ']'
     C     R             DSPLY
      * P1 and P3 add '!' to VA(3) through P2
     C                   EVAL      VA(3) = 'AB '
     C                   CALLP     P1()
     C                   CALLP     P3()
     C                   EVAL      R = '[' + VA(3) + ']'
     C     R             DSPLY
     C                   ENDDO
      * A varying element cut by += keeps its trailing blank: the old
      * runtime stores it as not varying, so the next += does not drop
      * it (and 'Y' is lost)
     C                   EVAL      VA(1) = 'ABCD'
     C                   EVAL      VA(1) += '  X'
     C                   EVAL      VA(1) += 'Y'
     C                   EVAL      R = '[' + VA(1) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
      * P1: a local I, then P2 called in an expression
     PP1               B
     DP1               PI
     DI                S              5  0 INZ(1)
     C                   EVAL      J = P2()
     PP1               E
      * P3: as P1, but P2 called by CALLP
     PP3               B
     DP3               PI
     DI                S              5  0 INZ(1)
     C                   CALLP     P2()
     PP3               E
      * P2: adds '!' to VA(I), I of the program, returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL      VA(I) += '!'
     C                   RETURN    0
     PP2               E
