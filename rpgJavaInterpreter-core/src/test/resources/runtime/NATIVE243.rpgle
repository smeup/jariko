      * NATIVE243: EVAL ARR(I) += x into elements of string arrays, where x
      * calls procedures, natively. Run by NativeRuntimeTest.
      * evalPlusWithCallsIntoStringElements, which checks the same output on
      * both runtimes and that no statement is handed to the old runtime but
      * BUMP's, below (and, with its test hook, the CALLP of P3).
      * As in the old runtime, ARR(I) += x is the assignment of
      * ARR(I) + x: the element is read first, then x (its calls), then
      * the sum is assigned to the element. A fixed element (FA) keeps
      * its trailing blanks, so it never changes; a varying element (VA)
      * keeps them too (issue #896): 'A ' + 'y2z' is 'A y2z'.
      * TAG counts its calls in N. BUMP changes I: the old runtime reads
      * VA(I) before the call and assigns VA(I) after it, so the sum of
      * VA(1) goes to VA(2); that statement stays on the old runtime.
      * PADD does the same += from a procedure; P1 has a local I and calls PADD
      * in an expression (it still adds to VA(I) of the program, I = 2), P3 the
      * same by CALLP (native; old runtime with the hook).
      *
      * RPG notes: fixed format, D = declarations (DIM(n) = array of n
      * elements; 5 = a string of 5 characters, padded with blanks;
      * VARYING = a string of up to 5 characters, like a Java String;
      * 5 0 = a number of 5 digits), C = code. DO n K ... ENDDO = loop
      * with K from 1 to n; EVAL = assignment; + joins strings; %CHAR =
      * number as text; DSPLY = displayed output (what the test checks);
      * SETON LR = end. P ... B and P ... E = start and end of a
      * procedure (PR = its prototype, PI = its interface, VALUE = a
      * parameter passed by value, RETURN = its value; its D lines are
      * its own data); CALLP = call of a procedure.
     DFA               S              5    DIM(3)
     DVA               S              5    DIM(3) VARYING
     DK                S              5  0
     DN                S              5  0
     DI                S              5  0 INZ(1)
     DJ                S              5  0
     DR                S            200    VARYING
     DTAG              PR             2    VARYING
     DpS                              1    VALUE
     DBUMP             PR             1
     DPADD             PR             5  0
     DP1               PR
     DP3               PR
      * Expected: [     ][     ][     ][A y2z][y4z][y6z] and N = 6
     C                   EVAL      VA(1) = 'A '
     C     1             DO        3             K
     C                   EVAL      FA(K) += TAG('x')
     C                   EVAL      VA(K) += TAG('y') + 'z'
     C                   ENDDO
     C                   EXSR      SHOW
     C     N             DSPLY
      * BUMP: on the old runtime, VA(2) = VA(1) + 'b', cut to 5: A y2z
      * (not delegated would give VA(2) + 'b')
     C                   EVAL      VA(I) += BUMP()
     C                   EXSR      SHOW
      * PADD from the main program, from P1 and from P3: VA(2) += 'q'
      * plus the count, three times, from empty (the last cut to 5)
     C                   EVAL      VA(2) = ''
     C                   EVAL      J = PADD()
     C                   CALLP     P1()
     C                   CALLP     P3()
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW: the elements of FA and VA between brackets
     C     SHOW          BEGSR
     C                   EVAL      R = '[' + FA(1) + '][' + FA(2) + ']['
     C                             + FA(3) + '][' + VA(1) + ']['
     C                             + VA(2) + '][' + VA(3) + ']'
     C     R             DSPLY
     C                   ENDSR
      * TAG: counts the call, returns the text and the count
     PTAG              B
     DTAG              PI             2    VARYING
     DpS                              1    VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pS + %CHAR(N)
     PTAG              E
      * BUMP: changes I of the program
     PBUMP             B
     DBUMP             PI             1
     C                   EVAL      I = I + 1
     C                   RETURN    'b'
     PBUMP             E
      * PADD: VA(I) += a tag, I of the program
     PPADD             B
     DPADD             PI             5  0
     C                   EVAL      VA(I) += TAG('q')
     C                   RETURN    0
     PPADD             E
      * P1: a local I, then PADD called in an expression
     PP1               B
     DP1               PI
     DI                S              5  0 INZ(3)
     C                   EVAL      J = PADD()
     PP1               E
      * P3: as P1, but PADD called by CALLP
     PP3               B
     DP3               PI
     DI                S              5  0 INZ(3)
     C                   CALLP     PADD()
     PP3               E
