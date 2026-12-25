      * NATIVE368: parameters passed by reference given back by calls in
      * expressions INSIDE procedures, run by NativeRuntimeTest.
      * referenceParametersInProcedures, which expects the same output on
      * both runtimes and checks which statements run on the old runtime.
      * As in the main program (see NATIVE357), the old runtime gives the
      * copy of a parameter passed by reference back right after the call,
      * before the rest of the expression, only to an argument that is a
      * variable and only when the copy differs from the value passed,
      * converted to the variable: here the variable is a local or a
      * parameter of the calling procedure, or a variable of the program.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = 5 digits, no decimals; a length alone = a string of that
      * length, VARYING = of variable length; N = indicator; DS = data
      * structure, its fields below it); C = code. P ... B and P ... E =
      * start and end of a procedure (PR = its prototype, PI = its
      * interface, a parameter line below them: no keyword = by
      * reference). EVAL = assignment; RETURN = the value of the
      * procedure; IF/ELSE/ENDIF; %CHAR = number as text; %LEN = length;
      * %TRIM = without blanks around; 'A' + B = text A followed by B;
      * DSPLY = the output the test asserts on; SETON LR = end of program.
     DX                S              5  0
     DY                S              5  0
     DR                S            100    VARYING
     DV                S             10    VARYING
     DDS               DS
     D  DSA                           3
     D  DSB                           3
     DPINC             PR             5  0
     DpN                              5  0
     DPLOC             PR            30    VARYING
     DPPAR             PR             5  0
     DpM                              5  0
     DPGLB             PR             5  0
     DPREC             PR             5  0
     DpN                              5  0
     DPAPP             PR            20    VARYING
     DpV                             10    VARYING
     DPLEN             PR             5  0
     DpS                             10
     DPSTR             PR            40    VARYING
     DPNOT             PR              N
     DpI                               N
     DPUSEI            PR            10
     DPORD             PR             5  0
     DPTYP             PR             5  0
     DPSET             PR             5  0
     DpT                              6
     DPDS              PR            10
     DPRS              PR             5  0
     DpS                             10    VARYING
     DpN                              5  0 VALUE
      * PLOC (locals L and K): 6 11 (see PLOC)
     C                   EVAL      R = PLOC()
     C     R             DSPLY
      * PPAR passes its parameter pM to PINC, which gives it back to pM;
      * pM changed, so X gets it back: X = 2, Y = 3 * 10. Output: 30 3
     C                   EVAL      X = 2
     C                   EVAL      Y = PPAR(X)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(X)
     C     R             DSPLY
      * PGLB passes X of the program to PINC: X = 3, PINC gives 4 and
      * X = 4, then + X: 8. Output: 8 4
     C                   EVAL      X = 3
     C                   EVAL      Y = PGLB()
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(X)
     C     R             DSPLY
      * PREC (recursive) gives its local K a value back from the call of
      * itself (see PREC): X = 2 gives 101, X = 102. Output: 101 102
     C                   EVAL      X = 2
     C                   EVAL      Y = PREC(X)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(X)
     C     R             DSPLY
      * PSTR (strings, see PSTR). Output: |abx|abx 10 cd        |
     C                   EVAL      R = PSTR()
     C     R             DSPLY
      * PUSEI (indicators, see PUSEI). Output: 0 0
     C                   EVAL      R = PUSEI()
     C     R             DSPLY
      * PORD reads its local L before the call that gives L a value back:
      * 1 + 2 = 3. On the old runtime (the order would be seen). Output: 3
     C                   EVAL      Y = PORD()
     C                   EVAL      R = %CHAR(Y)
     C     R             DSPLY
      * PTYP passes a local of 7 digits and 2 decimals to a parameter of 5
      * digits: on the old runtime (the value converted back). L = 1.50,
      * PINC gives 2 (1 + 1, the decimals cut) and L = 2.00: 4.
      * Output: 4
     C                   EVAL      Y = PTYP()
     C                   EVAL      R = %CHAR(Y)
     C     R             DSPLY
      * PDS passes the data structure DS of the program to PSET, a string
      * of 6 by reference, which sets it to XYZUVW: DS gets it back.
      * On the old runtime. Output: XYZ UVW
     C                   EVAL      DSA = 'abc'
     C                   EVAL      DSB = 'def'
     C                   EVAL      R = PDS()
     C     R             DSPLY
      * PRS (recursive) gives its varying local T a string back from the
      * call of itself (see PRS): V = m gives 2 and V = maaz.
      * Output: 2 maaz
     C                   EVAL      V = 'm'
     C                   EVAL      X = PRS(V: 2)
     C                   EVAL      R = %CHAR(X) + ' ' + V
     C     R             DSPLY
     C                   SETON                                        LR
      * PINC: pN = pN + 1, returned
     PPINC             B
     DPINC             PI             5  0
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN
     PPINC             E
      * PLOC: L = 1; PINC(L) gives 2 and L = 2, then + L: L = 4. With a
      * literal and an expression nothing goes back: K = 6 + 6, L stays
      * 4. Twice in a sum: 5 (L = 5) + 6 (L = 6), K = 11. Returns L K:
      * 6 11
     PPLOC             B
     DPLOC             PI            30    VARYING
     DL                S              5  0
     DK                S              5  0
     C                   EVAL      L = 1
     C                   EVAL      L = PINC(L) + L
     C                   EVAL      K = PINC(5) + PINC(L + 1)
     C                   EVAL      K = PINC(L) + PINC(L)
     C                   RETURN    %CHAR(L) + ' ' + %CHAR(K)
     PPLOC             E
      * PPAR: PINC(pM) * 10, pM given back by PINC
     PPPAR             B
     DPPAR             PI             5  0
     DpM                              5  0
     C                   RETURN    PINC(pM) * 10
     PPPAR             E
      * PGLB: PINC(X) + X, of the X of the program
     PPGLB             B
     DPGLB             PI             5  0
     C                   RETURN    PINC(X) + X
     PPGLB             E
      * PREC: 0 for pN <= 0. Else K = pN - 1, S = PREC(K) + K, pN set to
      * pN + 100, S returned. PREC(2): K = 1, PREC(1) (K = 0, PREC(0) is
      * 0, S = 0, its pN set to 101, given back to K of PREC(2)) is 0,
      * then + K (101): S = 101; pN = 102
     PPREC             B
     DPREC             PI             5  0
     DpN                              5  0
     DK                S              5  0
     DS                S              5  0
     C                   IF        pN <= 0
     C                   RETURN    0
     C                   ENDIF
     C                   EVAL      K = pN - 1
     C                   EVAL      S = PREC(K) + K
     C                   EVAL      pN = pN + 100
     C                   RETURN    S
     PPREC             E
      * PAPP: x added to pV, returned between bars
     PPAPP             B
     DPAPP             PI            20    VARYING
     DpV                             10    VARYING
     C                   EVAL      pV = pV + 'x'
     C                   RETURN    '|' + pV + '|'
     PPAPP             E
      * PLEN: the length of pS without blanks around
     PPLEN             B
     DPLEN             PI             5  0
     DpS                             10
     C                   RETURN    %LEN(%TRIM(pS))
     PPLEN             E
      * PSTR: the varying local V = ab gets abx back from PAPP, read after
      * the call: |abx|abx. V = cd passed to the fixed parameter of PLEN,
      * which only reads it: V gets its copy back padded to 10 (it
      * differs from cd). Returns |abx|abx 10 cd        |
     PPSTR             B
     DPSTR             PI            40    VARYING
     DV                S             10    VARYING
     DT                S             40    VARYING
     DN                S              5  0
     C                   EVAL      V = 'ab'
     C                   EVAL      T = PAPP(V) + V
     C                   EVAL      V = 'cd'
     C                   EVAL      N = PLEN(V)
     C                   RETURN    T + ' ' + %CHAR(%LEN(V)) + ' ' + V + '|'
     PPSTR             E
      * PNOT: pI set to NOT pI, returned
     PPNOT             B
     DPNOT             PI              N
     DpI                               N
     C                   IF        pI
     C                   EVAL      pI = *OFF
     C                   ELSE
     C                   EVAL      pI = *ON
     C                   ENDIF
     C                   RETURN    pI
     PPNOT             E
      * PUSEI: I = *ON; J = PNOT(I) is *OFF and I gets *OFF back.
      * Returns 0 0 (I and J, 1 for *ON)
     PPUSEI            B
     DPUSEI            PI            10
     DI                S               N
     DJ                S               N
     DT                S             10
     C                   EVAL      I = *ON
     C                   EVAL      J = PNOT(I)
     C                   IF        I
     C                   EVAL      T = '1'
     C                   ELSE
     C                   EVAL      T = '0'
     C                   ENDIF
     C                   IF        J
     C                   EVAL      T = %TRIM(T) + ' 1'
     C                   ELSE
     C                   EVAL      T = %TRIM(T) + ' 0'
     C                   ENDIF
     C                   RETURN    T
     PPUSEI            E
      * PORD: L = 1, L + PINC(L)
     PPORD             B
     DPORD             PI             5  0
     DL                S              5  0
     C                   EVAL      L = 1
     C                   RETURN    L + PINC(L)
     PPORD             E
      * PTYP: L = 1.50, PINC(L) + L
     PPTYP             B
     DPTYP             PI             5  0
     DL                S              7  2
     DK                S              5  0
     C                   EVAL      L = 1.5
     C                   EVAL      K = PINC(L) + L
     C                   RETURN    K
     PPTYP             E
      * PSET: pT set to XYZUVW, returns 1
     PPSET             B
     DPSET             PI             5  0
     DpT                              6
     C                   EVAL      pT = 'XYZUVW'
     C                   RETURN    1
     PPSET             E
      * PDS: PSET(DS), then DSA DSB returned
     PPDS              B
     DPDS              PI            10
     DN                S              5  0
     C                   EVAL      N = PSET(DS)
     C                   RETURN    DSA + ' ' + DSB
     PPDS              E
      * PRS: for pN <= 0, z added to pS and 0 returned. Else T = a,
      * K = PRS(T: pN - 1), which gives T a value back, T added to pS,
      * K + 1 returned. PRS(m: 2): T = a, PRS(a: 1) (its T = a, PRS(a: 0)
      * gives it az back, its pS = a + az = aaz) gives T = aaz back:
      * pS = maaz, 2 returned
     PPRS              B
     DPRS              PI             5  0
     DpS                             10    VARYING
     DpN                              5  0 VALUE
     DT                S             10    VARYING
     DK                S              5  0
     C                   IF        pN <= 0
     C                   EVAL      pS = pS + 'z'
     C                   RETURN    0
     C                   ENDIF
     C                   EVAL      T = 'a'
     C                   EVAL      K = PRS(T: pN - 1)
     C                   EVAL      pS = pS + T
     C                   RETURN    K + 1
     PPRS              E
