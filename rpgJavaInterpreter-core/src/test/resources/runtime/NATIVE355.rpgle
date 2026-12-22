      * NATIVE355: indicators (type N) and varying strings passed to
      * procedures, run by NativeRuntimeTest.indicatorParameters, which expects
      * the same output on both runtimes and checks which statements run on the
      * old runtime. The old runtime gives a parameter passed by reference a
      * COPY of the argument (an indicator: '1' is *ON, any other string *OFF)
      * and, at the end of the call, gives the copy back to the argument only
      * when it is a variable (not *INxx, a literal or an expression) and when
      * the copy differs from the value passed. So the procedure does not see
      * the caller's variable change while it runs.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * N = indicator, *ON or *OFF, '1' or '0' as text; 5 0 = 5 digits, no
      * decimals; a length alone = a string of that length, VARYING = of
      * variable length); C = code. P ... B and P ... E = start and end of a
      * procedure (PR = its prototype, PI = its interface, a parameter line
      * below them: no keyword = by reference, VALUE = by value,
      * OPTIONS(*NOPASS) = may be left out). *INxx = indicator xx of the
      * program. EVAL = assignment; RETURN = the value of the procedure; CALLP
      * = call of a procedure; IF/ENDIF; NOT = negation; %CHAR = number as
      * text; %PARMS = the number of arguments passed; 'A' + I = text A
      * followed by '1' or '0'; DSPLY = the output the test asserts on; SETON
      * LR = end of program.
     DI1               S               N
     DI2               S               N
     DG                S               N
     DX                S              5  0
     DY                S              5  0
     DV                S              5    VARYING
     DR                S            100    VARYING
     DPNEG             PR
     DpIn                              N
     DpOut                             N
     DPSHOW            PR
     DpG                               N
     DpO                               N
     DPCNT             PR             5  0
     DpI                               N
     DpD                              5  0 VALUE
     DPVAL             PR
     DpI                               N   VALUE
     DPLIT             PR            20    VARYING
     DpI                               N
     DpS                              3
     DPVAR             PR            20    VARYING
     DpV                             10    VARYING
     DPVARW            PR
     DpV                             10    VARYING
     DPNOP             PR             5  0
     DpA                              5  0 VALUE
     DpB                               N   OPTIONS(*NOPASS)
     DPCALLER          PR
      * PNEG gives I2 = NOT I1: I1 *OFF, I2 *ON. With *INxx nothing is
      * given back: *IN01 stays *OFF (on IBM i it would be *ON): |010
     C                   EVAL      I1 = *OFF
     C                   EVAL      *IN01 = *OFF
     C                   EVAL      *IN02 = *OFF
     C                   CALLP     PNEG(I1: I2)
     C                   CALLP     PNEG(*IN02: *IN01)
     C                   EVAL      R = '|' + I1 + I2 + *IN01
     C     R             DSPLY
      * PSHOW sets G of the program to *ON, then pO to its copy pG, still
      * *OFF; pG unchanged gives nothing back: G *ON, I1 *OFF: |10
     C                   EVAL      G = *OFF
     C                   EVAL      I1 = *ON
     C                   CALLP     PSHOW(G: I1)
     C                   EVAL      R = '|' + G + I1
     C     R             DSPLY
      * PCNT (recursive) only reads pI: I1 *OFF gives 0, I2 *ON with 2
      * gives 2 + 1 = 3; then 1 + 0, followed by I2: 3 11
     C                   EVAL      X = PCNT(I1: 3) + PCNT(I2: 2)
     C                   EVAL      Y = PCNT(I2: 1) + PCNT(I1: 1)
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y) + I2
     C     R             DSPLY
      * PVAL sets its VALUE copy: I1 stays *OFF; PNEG writes a copy of
      * *IN03, not given back: |00
     C                   CALLP     PVAL(I1)
     C                   EVAL      *IN03 = *OFF
     C                   CALLP     PNEG(I1: *IN03)
     C                   EVAL      R = '|' + I1 + *IN03
     C     R             DSPLY
      * PLIT negates pI and returns pS followed by it; literals and *IN01
      * get nothing back: AB 0CD 1EF 1. With I1 (a variable it writes,
      * on the old runtime) I1 gets *ON back: GH 11
     C                   EVAL      R = PLIT('1': 'AB') + PLIT('0': 'CD')
     C                   EVAL      R = R + PLIT(*IN01: 'EF')
     C     R             DSPLY
     C                   EVAL      R = PLIT(I1: 'GH')
     C                   EVAL      R = R + I1
     C     R             DSPLY
      * Varying strings: literals shorter and longer than pV (cut to 10)
      * give nothing back; V, a variable PVARW writes, gets abx back (on
      * the old runtime): |abc||abcdefghij|abx
     C                   EVAL      V = 'ab'
     C                   CALLP     PVARW(V)
     C                   EVAL      R = PVAR('abc') + PVAR('abcdefghijkl') + V
     C     R             DSPLY
      * *NOPASS: PNOP gives %PARMS * 10, + 1 when pB is *ON. Both passed
      * (I2 *ON): 21; pB left out (on the old runtime), read as *OFF
      * without an error: 10. Output: 21 10
     C                   EVAL      X = PNOP(1: I2)
     C                   EVAL      Y = PNOP(1)
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y)
     C     R             DSPLY
      * PCALLER (on the old runtime: a CALLP in it) calls PNEG(I2: I1):
      * I1 *OFF: |0
     C                   EVAL      I1 = *ON
     C                   CALLP     PCALLER()
     C                   EVAL      R = '|' + I1
     C     R             DSPLY
     C                   SETON                                        LR
      * PNEG: pOut = NOT pIn
     PPNEG             B
     DPNEG             PI
     DpIn                              N
     DpOut                             N
     C                   EVAL      pOut = NOT(pIn)
     PPNEG             E
      * PSHOW: G of the program *ON, then pO = pG
     PPSHOW            B
     DPSHOW            PI
     DpG                               N
     DpO                               N
     C                   EVAL      G = *ON
     C                   EVAL      pO = pG
     PPSHOW            E
      * PCNT: pD + PCNT(pI: pD - 1) when pI is *ON and pD > 0, else 0
     PPCNT             B
     DPCNT             PI             5  0
     DpI                               N
     DpD                              5  0 VALUE
     C                   IF        NOT(pI) OR pD <= 0
     C                   RETURN    0
     C                   ENDIF
     C                   RETURN    pD + PCNT(pI: pD - 1)
     PPCNT             E
      * PVAL: its copy pI = *ON
     PPVAL             B
     DPVAL             PI
     DpI                               N   VALUE
     C                   EVAL      pI = *ON
     PPVAL             E
      * PLIT: pI = NOT pI, then pS followed by pI
     PPLIT             B
     DPLIT             PI            20    VARYING
     DpI                               N
     DpS                              3
     C                   EVAL      pI = NOT(pI)
     C                   RETURN    pS + pI
     PPLIT             E
      * PVAR: pV between bars
     PPVAR             B
     DPVAR             PI            20    VARYING
     DpV                             10    VARYING
     C                   RETURN    '|' + pV + '|'
     PPVAR             E
      * PVARW: x added to pV
     PPVARW            B
     DPVARW            PI
     DpV                             10    VARYING
     C                   EVAL      pV = pV + 'x'
     PPVARW            E
      * PNOP: %PARMS * 10, + 1 when pB is *ON
     PPNOP             B
     DPNOP             PI             5  0
     DpA                              5  0 VALUE
     DpB                               N   OPTIONS(*NOPASS)
     DNR               S              5  0
     C                   EVAL      NR = %PARMS * 10
     C                   IF        pB
     C                   EVAL      NR = NR + 1
     C                   ENDIF
     C                   RETURN    NR
     PPNOP             E
      * PCALLER: PNEG(I2: I1)
     PPCALLER          B
     DPCALLER          PI
     C                   CALLP     PNEG(I2: I1)
     PPCALLER          E
