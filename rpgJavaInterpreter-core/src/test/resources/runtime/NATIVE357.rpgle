      * NATIVE357: strings and numbers passed by reference to procedures,
      * by CALLP and in expressions, run by NativeRuntimeTest.
      * referenceParameters, which expects the same output on both
      * runtimes and checks which statements run on the old runtime. The
      * old runtime gives a parameter passed by reference a COPY of the
      * argument (a string cut or padded to the parameter) and, at the end
      * of a call that did not fail, gives the copy back to the argument
      * only when it is a variable (not a literal or an expression) and
      * when the copy differs from the value passed, coerced to the
      * variable. In an expression the value goes back right after the
      * call, before the rest of the expression is evaluated: X = P(X) + X
      * reads the X that P gave back, X + P(X) the one before the call.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = 5 digits, no decimals; a length alone = a string of that
      * length, VARYING = of variable length); C = code. P ... B and
      * P ... E = start and end of a procedure (PR = its prototype, PI =
      * its interface, a parameter line below them: no keyword = by
      * reference). EVAL = assignment; RETURN = the value of the
      * procedure; CALLP = call of a procedure; IF/ELSE/ENDIF; %CHAR =
      * number as text; %LEN = length; %TRIM = without blanks around; 'A' +
      * B = text A followed by B; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DX                S              5  0
     DY                S              5  0
     DC                S             10
     DL                S             20
     DV                S             10    VARYING
     DR                S            100    VARYING
     DPINC             PR             5  0
     DpN                              5  0
     DPCAT             PR
     DpA                             10
     DpB                             10
     DpOut                           20
     DPLEN             PR             5  0
     DpS                             10
     DPAPP             PR            20    VARYING
     DpV                             10    VARYING
     DPSUM             PR             5  0
     DpN                              5  0
     DPNONE            PR
     DpS                             10
     DPCALLER          PR
      * PINC adds 1 to its parameter and returns it. X = 1: PINC(X) gives
      * 2 and X = 2, then + X (2): 4. Literal and expression: X stays 4,
      * Y = 6 + 6. Output: 4 12 4
     C                   EVAL      X = 1
     C                   EVAL      X = PINC(X) + X
     C                   EVAL      Y = PINC(5) + PINC(X + 1)
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y) + ' '
     C                             + %CHAR(X)
     C     R             DSPLY
      * Twice in a sum: 5 (X = 5) + 6 (X = 6), then X = 11. On the old
      * runtime, X read before the call: Y = 11 + 12, X = 12. Then
      * PINC(X) = 13 > X: X is 13 after the call, so ELSE: 11 23 E 13
     C                   EVAL      X = PINC(X) + PINC(X)
     C                   EVAL      R = %CHAR(X)
     C                   EVAL      Y = X + PINC(X)
     C                   IF        PINC(X) > X
     C                   EVAL      R = R + ' ' + %CHAR(Y) + ' T'
     C                   ELSE
     C                   EVAL      R = R + ' ' + %CHAR(Y) + ' E'
     C                   ENDIF
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C     R             DSPLY
      * PCAT gives pOut = pA followed by pB. L gets ab and ab in 20
      * characters; V (VARYING 10) gets cd        e         cut to 10:
      * |ab        ab        |cd        |10
     C                   EVAL      C = 'ab'
     C                   CALLP     PCAT(C: C: L)
     C                   EVAL      V = 'x'
     C                   CALLP     PCAT('cd': 'e': V)
     C                   EVAL      R = '|' + L + '|' + V + '|'
     C                             + %CHAR(%LEN(V))
     C     R             DSPLY
      * PLEN only reads pS (10): C (10) gets nothing back; V = 'ab' (2)
      * differs from its copy, padded to 10, which it gets back: its
      * length is then 10. PNONE never names pS: V = 'cd' gets its copy
      * back too, cd and 8 blanks. Output: 2 2 10 10cd        |
     C                   EVAL      V = 'ab'
     C                   EVAL      X = PLEN(C)
     C                   EVAL      Y = PLEN(V)
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y) + ' '
     C                             + %CHAR(%LEN(V))
     C                   EVAL      V = 'cd'
     C                   CALLP     PNONE(V)
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(V)) + V + '|'
     C     R             DSPLY
      * PAPP adds x to pV and returns it between bars: V = ab gets abx
      * back, read after the call: |abx|abx. On the old runtime, V read
      * before the call: abx|abxx|, V = abxx. Output: |abx|abx abx|abxx|
      * abxx
     C                   EVAL      V = 'ab'
     C                   EVAL      R = PAPP(V) + V
     C                   EVAL      R = R + ' ' + V + PAPP(V)
     C                   EVAL      R = R + ' ' + V
     C     R             DSPLY
      * PSUM (recursive): pN + PSUM(pN - 1), setting pN to 0; only the
      * outer call gives 0 back to X: Y = 3 + 2 + 1 + 0 = 6, X = 0, then
      * + X: 6 0
     C                   EVAL      X = 3
     C                   EVAL      Y = PSUM(X) + X
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(X)
     C     R             DSPLY
      * PCALLER (on the old runtime: a DSPLY in it) calls PINC on X = 7:
      * 8 + 8 = 16, then shows it
     C                   EVAL      X = 7
     C                   CALLP     PCALLER()
     C                   SETON                                        LR
      * PINC: pN = pN + 1, returned
     PPINC             B
     DPINC             PI             5  0
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN
     PPINC             E
      * PCAT: pOut = pA followed by pB
     PPCAT             B
     DPCAT             PI
     DpA                             10
     DpB                             10
     DpOut                           20
     C                   EVAL      pOut = pA + pB
     PPCAT             E
      * PLEN: the length of pS without blanks around
     PPLEN             B
     DPLEN             PI             5  0
     DpS                             10
     C                   RETURN    %LEN(%TRIM(pS))
     PPLEN             E
      * PAPP: x added to pV, returned between bars
     PPAPP             B
     DPAPP             PI            20    VARYING
     DpV                             10    VARYING
     C                   EVAL      pV = pV + 'x'
     C                   RETURN    '|' + pV + '|'
     PPAPP             E
      * PSUM: 0 for pN <= 0, else pN + PSUM(pN - 1), with pN set to 0
     PPSUM             B
     DPSUM             PI             5  0
     DpN                              5  0
     DK                S              5  0
     C                   IF        pN <= 0
     C                   RETURN    0
     C                   ENDIF
     C                   EVAL      K = pN
     C                   EVAL      pN = 0
     C                   RETURN    K + PSUM(K - 1)
     PPSUM             E
      * PNONE: nothing
     PPNONE            B
     DPNONE            PI
     DpS                             10
     PPNONE            E
      * PCALLER: X = PINC(X) + X of the program, shown
     PPCALLER          B
     DPCALLER          PI
     DT                S             10
     C                   EVAL      X = PINC(X) + X
     C                   EVAL      T = %CHAR(X)
     C     T             DSPLY
     PPCALLER          E
