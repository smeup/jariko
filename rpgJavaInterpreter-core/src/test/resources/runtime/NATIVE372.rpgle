      * NATIVE372: CALLP INSIDE procedures, run by NativeRuntimeTest.
      * callPInProcedures, which expects the same output on both runtimes
      * and checks which statements run on the old runtime. The old CALLP
      * evaluates its call as an expression does (see NATIVE368): a
      * parameter passed by reference gives its copy back right after the
      * call, only to an argument that is a variable and only when the
      * copy differs from the value passed, converted to the variable:
      * here a local or a parameter of the calling procedure, or a
      * variable of the program. An array passed gets its copy back the
      * same way.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = 5 digits, no decimals; a length alone = a string of that
      * length, VARYING = of variable length; N = indicator; DIM(3) = an
      * array of 3 elements); C = code. P ... B and P ... E = start and end
      * of a procedure (PR = its prototype, PI = its interface, with no
      * type when it gives no value; a parameter line below them: no
      * keyword = by reference, VALUE = by value, OPTIONS(*NOPASS) = may be
      * left out). CALLP = call of a procedure, its value (if any) not
      * used; EVAL = assignment; RETURN = the value of the procedure;
      * IF/ENDIF; %PARMS = the number of arguments of the running call;
      * %CHAR = number as text; 'A' + B = text A followed by B; DSPLY =
      * the output the test asserts on; SETON LR = end of program.
     DX                S              5  0
     DV                S             10    VARYING
     DGA               S              5  0 DIM(3)
     DR                S            100    VARYING
     DPINC             PR
     DpN                              5  0
     DPADDV            PR             5  0
     DpN                              5  0
     DpD                              5  0 VALUE
     DPSET             PR
     DpN                              5  0
     DpD                              5  0 VALUE
     DPAPP             PR
     DpV                             10    VARYING
     DPFIX             PR
     DpS                             10
     DPNOT             PR
     DpI                               N
     DPDBL             PR
     DpA                              5  0 DIM(3)
     DPCNT             PR
     DpN                              5  0
     DpO                              5  0 OPTIONS(*NOPASS)
     DPDOWN            PR
     DpN                              5  0
     DPFACT            PR             5  0
     DpN                              5  0
     DPSUM             PR
     DpN                              5  0
     DpD                              5  0 VALUE
     DPSAY             PR
     DPLOC             PR           100    VARYING
     DPPAR             PR             5  0
     DpM                              5  0
     DPGLB             PR             5  0
     DPARR             PR           100    VARYING
     DPNOP             PR           100    VARYING
     DPREC             PR           100    VARYING
     DPNEST            PR           100    VARYING
     DPORD             PR             5  0
     DPCALLS           PR             5  0
      * PLOC: locals by CALLP (see PLOC). Output: 7 abx|ok!       |0
     C                   EVAL      R = PLOC()
     C     R             DSPLY
      * PPAR passes its parameter pM to PINC twice: pM = 3 + 2, given back
      * to X of the program (5), then X = 5 * 10. Output: 50
     C                   EVAL      X = 3
     C                   EVAL      X = PPAR(X)
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
      * PGLB passes X and V of the program to PINC and PAPP: X = 8,
      * V = mx. Output: 8 8 mx
     C                   EVAL      X = 7
     C                   EVAL      V = 'm'
     C                   EVAL      R = %CHAR(PGLB())
     C                   EVAL      R = R + ' ' + %CHAR(X) + ' ' + V
     C     R             DSPLY
      * PARR doubles its local array and GA of the program by CALLP (see
      * PARR). Output: 2 4 6|20 40 60
     C                   EVAL      GA(1) = 10
     C                   EVAL      GA(2) = 20
     C                   EVAL      GA(3) = 30
     C                   EVAL      R = PARR()
     C     R             DSPLY
      * PNOP leaves out the *NOPASS parameter of PCNT, then passes it (see
      * PNOP). Output: 10 20 5
     C                   EVAL      R = PNOP()
     C     R             DSPLY
      * PREC calls the recursive PDOWN and PFACT by CALLP (see PREC).
      * Output: 3 24
     C                   EVAL      R = PREC()
     C     R             DSPLY
      * PNEST: a CALLP whose argument calls a procedure (see PNEST).
      * Output: 6 4
     C                   EVAL      R = PNEST()
     C     R             DSPLY
      * PORD reads L before the call in its arguments that gives L a value
      * back: on the old runtime (the order would be seen). Output: 13
     C                   EVAL      R = %CHAR(PORD())
     C     R             DSPLY
      * PCALLS calls PSAY, whose DSPLY the test keeps on the old runtime:
      * so PSAY and PCALLS run there. Output: hi, then 1
     C                   EVAL      R = %CHAR(PCALLS())
     C     R             DSPLY
     C                   SETON                                        LR
      * PINC: pN = pN + 1
     PPINC             B
     DPINC             PI
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     PPINC             E
      * PADDV: pN = pN + pD, returned
     PPADDV            B
     DPADDV            PI             5  0
     DpN                              5  0
     DpD                              5  0 VALUE
     C                   EVAL      pN = pN + pD
     C                   RETURN    pN
     PPADDV            E
      * PSET: pN = pD
     PPSET             B
     DPSET             PI
     DpN                              5  0
     DpD                              5  0 VALUE
     C                   EVAL      pN = pD
     PPSET             E
      * PAPP: x added to pV
     PPAPP             B
     DPAPP             PI
     DpV                             10    VARYING
     C                   EVAL      pV = pV + 'x'
     PPAPP             E
      * PFIX: ! added after the text of pS
     PPFIX             B
     DPFIX             PI
     DpS                             10
     C                   EVAL      pS = %TRIM(pS) + '!'
     PPFIX             E
      * PNOT: pI set to NOT pI
     PPNOT             B
     DPNOT             PI
     DpI                               N
     C                   IF        pI
     C                   EVAL      pI = *OFF
     C                   ELSE
     C                   EVAL      pI = *ON
     C                   ENDIF
     PPNOT             E
      * PDBL: each element of pA doubled
     PPDBL             B
     DPDBL             PI
     DpA                              5  0 DIM(3)
     C                   EVAL      pA(1) = pA(1) * 2
     C                   EVAL      pA(2) = pA(2) * 2
     C                   EVAL      pA(3) = pA(3) * 2
     PPDBL             E
      * PCNT: pN = %PARMS * 10; with 2 arguments pO = pO + 1 too
     PPCNT             B
     DPCNT             PI
     DpN                              5  0
     DpO                              5  0 OPTIONS(*NOPASS)
     C                   EVAL      pN = %PARMS * 10
     C                   IF        %PARMS > 1
     C                   EVAL      pO = pO + 1
     C                   ENDIF
     PPCNT             E
      * PDOWN: for pN > 0, K = pN - 1, PDOWN(K) (which gives K back),
      * pN = K + 1. PDOWN(2): K = 1, PDOWN(1) (K = 0, PDOWN(0) changes
      * nothing, its pN = 1: unchanged, nothing back) gives 1 back: K = 1,
      * pN = 2, unchanged. So pN is always given back unchanged: 3 stays 3
     PPDOWN            B
     DPDOWN            PI
     DpN                              5  0
     DK                S              5  0
     C                   IF        pN > 0
     C                   EVAL      K = pN - 1
     C                   CALLP     PDOWN(K)
     C                   EVAL      pN = K + 1
     C                   ENDIF
     PPDOWN            E
      * PFACT: pN set to the factorial of pN, returned. K = pN - 1; for
      * K > 0, PFACT(K) gives K its factorial back, pN = pN * K. The CALLP
      * comes before any RETURN of PFACT: 4 gives 24
     PPFACT            B
     DPFACT            PI             5  0
     DpN                              5  0
     DK                S              5  0
     C                   EVAL      K = pN - 1
     C                   IF        K > 0
     C                   CALLP     PFACT(K)
     C                   EVAL      pN = pN * K
     C                   ENDIF
     C                   RETURN    pN
     PPFACT            E
      * PSUM: pN = pN * 10 + pD
     PPSUM             B
     DPSUM             PI
     DpN                              5  0
     DpD                              5  0 VALUE
     C                   EVAL      pN = pN * 10 + pD
     PPSUM             E
      * PSAY: shows hi
     PPSAY             B
     DPSAY             PI
     DT                S             10
     C                   EVAL      T = 'hi'
     C     T             DSPLY
     PPSAY             E
      * PLOC: L = 1, PINC(L) gives 2, PADDV(L: 5) gives 7 (its value is
      * not used). V = ab gets abx from PAPP; S = ok gets ok! from PFIX;
      * I = *ON gets *OFF from PNOT. Returns 7 abx|ok!       |0
     PPLOC             B
     DPLOC             PI           100    VARYING
     DL                S              5  0
     DV                S             10    VARYING
     DS                S             10
     DI                S               N
     DT                S            100    VARYING
     C                   EVAL      L = 1
     C                   CALLP     PINC(L)
     C                   CALLP     PADDV(L: 5)
     C                   EVAL      V = 'ab'
     C                   CALLP     PAPP(V)
     C                   EVAL      S = 'ok'
     C                   CALLP     PFIX(S)
     C                   EVAL      I = *ON
     C                   CALLP     PNOT(I)
     C                   EVAL      T = %CHAR(L) + ' ' + V + '|' + S + '|'
     C                   IF        I
     C                   EVAL      T = T + '1'
     C                   ELSE
     C                   EVAL      T = T + '0'
     C                   ENDIF
     C                   RETURN    T
     PPLOC             E
      * PPAR: PINC(pM) twice, pM * 10 returned
     PPPAR             B
     DPPAR             PI             5  0
     DpM                              5  0
     C                   CALLP     PINC(pM)
     C                   CALLP     PINC(pM)
     C                   RETURN    pM * 10
     PPPAR             E
      * PGLB: PINC(X) and PAPP(V) of the program, X returned
     PPGLB             B
     DPGLB             PI             5  0
     C                   CALLP     PINC(X)
     C                   CALLP     PAPP(V)
     C                   RETURN    X
     PPGLB             E
      * PARR: L = 1 2 3, PDBL(L) and PDBL(GA). Returns L|GA
     PPARR             B
     DPARR             PI           100    VARYING
     DL                S              5  0 DIM(3)
     DT                S            100    VARYING
     C                   EVAL      L(1) = 1
     C                   EVAL      L(2) = 2
     C                   EVAL      L(3) = 3
     C                   CALLP     PDBL(L)
     C                   CALLP     PDBL(GA)
     C                   EVAL      T = %CHAR(L(1)) + ' ' + %CHAR(L(2)) + ' '
     C                   EVAL      T = T + %CHAR(L(3)) + '|'
     C                   EVAL      T = T + %CHAR(GA(1)) + ' '
     C                   EVAL      T = T + %CHAR(GA(2)) + ' ' + %CHAR(GA(3))
     C                   RETURN    T
     PPARR             E
      * PNOP: PCNT(A) gives A = 10; B = 4, PCNT(A: B) gives A = 20, B = 5.
      * Returns 10 20 5
     PPNOP             B
     DPNOP             PI           100    VARYING
     DA                S              5  0
     DB                S              5  0
     DT                S            100    VARYING
     C                   CALLP     PCNT(A)
     C                   EVAL      T = %CHAR(A)
     C                   EVAL      B = 4
     C                   CALLP     PCNT(A: B)
     C                   RETURN    T + ' ' + %CHAR(A) + ' ' + %CHAR(B)
     PPNOP             E
      * PREC: N = 3, PDOWN(N) leaves 3; F = 4, PFACT(F) gives 24.
      * Returns 3 24
     PPREC             B
     DPREC             PI           100    VARYING
     DN                S              5  0
     DF                S              5  0
     C                   EVAL      N = 3
     C                   CALLP     PDOWN(N)
     C                   EVAL      F = 4
     C                   CALLP     PFACT(F)
     C                   RETURN    %CHAR(N) + ' ' + %CHAR(F)
     PPREC             E
      * PNEST: K = 2, L = 0; PSET(L: PADDV(K: 4)): PADDV gives K = 6 back
      * and 6, PSET sets L to it. Then PSET(L: K - 2): L = 4.
      * Returns 6 4 (K then L)
     PPNEST            B
     DPNEST            PI           100    VARYING
     DK                S              5  0
     DL                S              5  0
     DT                S            100    VARYING
     C                   EVAL      K = 2
     C                   CALLP     PSET(L: PADDV(K: 4))
     C                   CALLP     PSET(L: K - 2)
     C                   RETURN    %CHAR(K) + ' ' + %CHAR(L)
     PPNEST            E
      * PORD: L = 1, PSUM(L: PADDV(L: 2)): L is read (1) before PADDV
      * gives L = 3 back and 3; PSUM gets 1 and 3, gives 13 back to L.
      * Returns 13
     PPORD             B
     DPORD             PI             5  0
     DL                S              5  0
     C                   EVAL      L = 1
     C                   CALLP     PSUM(L: PADDV(L: 2))
     C                   RETURN    L
     PPORD             E
      * PCALLS: PSAY, then 1 returned
     PPCALLS           B
     DPCALLS           PI             5  0
     C                   CALLP     PSAY()
     C                   RETURN    1
     PPCALLS           E
