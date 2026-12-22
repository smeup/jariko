      * NATIVE344: CONST parameters, run by NativeRuntimeTest.constParameters,
      * which expects the same output on both runtimes and checks which
      * statements run on the old runtime: only the call of PCT (a CONST
      * parameter in CAT, which the native runtime does not take as a read) and,
      * when the test keeps CALLP inside procedures there, the call of PNN.
      * A CONST parameter is read-only: the old runtime passes it as a VALUE
      * one, a copy of the argument converted to the type of the parameter,
      * never given back to the caller. The argument can be a literal, an
      * expression, a field of a data structure or an element of an array.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 7 0 = 7 digits, 0 decimals; 5P 2 = packed, 5S 2 = zoned; 10I 0 =
      * integer; a length alone = a string of that length; VARYING = a
      * string of variable length; DIM(3) = array of 3 elements; DS = data
      * structure, its fields below it; INZ = initial value); C = code.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, a parameter line below them: CONST =
      * read-only, VALUE = by value). EVAL = assignment; RETURN = the value of
      * the procedure; CALLP = call of a procedure; %CHAR = number as text;
      * %LEN = length; %TRIM = without blanks around; IF/ENDIF; CAT = string
      * concatenation; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DN7               S              7  0 INZ(123)
     DZ                S              7S 2 INZ(12.34)
     DI                S             10I 0 INZ(-42)
     DS                S             10    INZ('HELLO')
     DV                S             20    VARYING INZ('AB')
     DR                S            100    VARYING
     DJ                S              9  2
     DK                S              7  0
     DG                S              7  0
     DARR              S              5  0 DIM(3)
     DDS               DS
     D DSF                            4S 0 INZ(77)
     D DSC                            6    INZ('XYZ')
     DPNUM             PR             9  2
     DpN                              5P 2 CONST
     DPINT             PR            10I 0
     DpI                              3I 0 CONST
     DPSTR             PR            30    VARYING
     DpS                              5    CONST
     DPVAR             PR            30    VARYING
     DpV                             10    CONST VARYING
     DPREC             PR             7  0
     DpN                              3  0 CONST
     DPMIX             PR            30    VARYING
     DpA                              5  0 CONST
     DpB                              5  0 VALUE
     DpC                              3    CONST
     DPVOID            PR
     DpN                              7  0 CONST
     DPCT              PR            30    VARYING
     DpS                              5    CONST
     DPNN              PR            30    VARYING
     DNOP              PR
      * Numbers into a packed 5 2 CONST (PNUM gives it * 2): a zoned 7 0
      * (123), a zoned 7 2 (12.34), an integer (-42), a literal (7), a
      * literal with more decimals (1.239), an element (ARR(2) = 5), a
      * field (DSF = 77), an expression (123 - 42 = 81), a call (PNUM(3)
      * = 6): 246.00 24.68 -84.00 14.00 2.46 (1.239 cut to 1.23) 10.00
      * 154.00 162.00 12.00
     C                   EVAL      ARR(2) = 5
     C                   EVAL      R = %CHAR(PNUM(N7))
     C                   EVAL      J = PNUM(Z)
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(I)
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(7)
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(1.239)
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(ARR(2))
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(DSF)
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(N7 + I)
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C                   EVAL      J = PNUM(PNUM(3))
     C                   EVAL      R = R + ' ' + %CHAR(J)
     C     R             DSPLY
      * Into an integer 3I 0 CONST (PINT gives it + 1): 2.7 (cut to 2),
      * -5, N7 (123): 3 -4 124
     C                   EVAL      R = %CHAR(PINT(2.7))
     C                   EVAL      R = R + ' ' + %CHAR(PINT(-5))
     C                   EVAL      R = R + ' ' + %CHAR(PINT(N7))
     C     R             DSPLY
      * Strings into a fixed 5 CONST (PSTR gives |pS|): S (HELLO), a
      * longer literal (cut), a shorter one (padded with blanks), a field
      * of the DS (XYZ), a varying (AB), an expression (HELLOZ, cut):
      * |HELLO||ABCDE||AB   ||XYZ  ||AB   ||HELLO|
     C                   EVAL      R = PSTR(S) + PSTR('ABCDEFG') + PSTR('AB')
     C                   EVAL      R = R + PSTR(DSC) + PSTR(V)
     C                   EVAL      R = R + PSTR(%TRIM(S) + 'Z')
     C     R             DSPLY
      * Into a VARYING 10 CONST (PVAR gives |pV| and its length): a
      * literal, S (a fixed 10: it keeps its trailing blanks), V, a longer
      * one (cut): |AB|2|HELLO     |10|AB|2|ABCDEFGHIJ|10
     C                   EVAL      R = PVAR('AB') + PVAR(S) + PVAR(V)
     C                   EVAL      R = R + PVAR('ABCDEFGHIJKL')
     C     R             DSPLY
      * Recursion: PREC(4) = 4 + 3 + 2 + 1 + 0 = 10; and mixed CONST and
      * VALUE parameters (PMIX: 124 + 2, QW padded to 3); CALLP of a
      * procedure without a value (PVOID sets G to its parameter * 3: 369),
      * N7 unchanged: 10 126QW  369 123
     C                   EVAL      K = PREC(4)
     C                   EVAL      R = %CHAR(K) + ' ' + PMIX(N7 + 1: 2: 'QW')
     C                   CALLP     PVOID(N7)
     C                   EVAL      R = R + ' ' + %CHAR(G) + ' ' + %CHAR(N7)
     C     R             DSPLY
      * On the old runtime: PCT (its CONST parameter read by CAT), PNN (with the
      * test hook), which calls PSTR: |HELLOX||Q |
     C                   EVAL      R = PCT(S)
     C                   EVAL      R = R + PNN()
     C     R             DSPLY
     C                   SETON                                        LR
      * PNUM: its parameter * 2
     PPNUM             B
     DPNUM             PI             9  2
     DpN                              5P 2 CONST
     C                   RETURN    pN * 2
     PPNUM             E
      * PINT: its parameter + 1
     PPINT             B
     DPINT             PI            10I 0
     DpI                              3I 0 CONST
     C                   RETURN    pI + 1
     PPINT             E
      * PSTR: its parameter between bars
     PPSTR             B
     DPSTR             PI            30    VARYING
     DpS                              5    CONST
     C                   RETURN    '|' + pS + '|'
     PPSTR             E
      * PVAR: its parameter between bars, then its length
     PPVAR             B
     DPVAR             PI            30    VARYING
     DpV                             10    CONST VARYING
     C                   RETURN    '|' + pV + '|' + %CHAR(%LEN(pV))
     PPVAR             E
      * PREC: pN + PREC(pN - 1), 0 when pN <= 0
     PPREC             B
     DPREC             PI             7  0
     DpN                              3  0 CONST
     C                   IF        pN <= 0
     C                   RETURN    0
     C                   ENDIF
     C                   RETURN    pN + PREC(pN - 1)
     PPREC             E
      * PMIX: pA + pB as text, then pC
     PPMIX             B
     DPMIX             PI            30    VARYING
     DpA                              5  0 CONST
     DpB                              5  0 VALUE
     DpC                              3    CONST
     C                   RETURN    %CHAR(pA + pB) + pC
     PPMIX             E
      * PVOID: G of the program = its parameter * 3
     PPVOID            B
     DPVOID            PI
     DpN                              7  0 CONST
     C                   EVAL      G = pN * 3
     PPVOID            E
      * PCT: its parameter followed by X (CAT), between bars
     PPCT              B
     DPCT              PI            30    VARYING
     DpS                              5    CONST
     DL                S             30
     C     pS            CAT       'X'           L
     C                   RETURN    '|' + %TRIM(L) + '|'
     PPCT              E
      * PNN: PSTR(Q); NOP, called by CALLP, does nothing (the test hook runs PNN
      * on the old runtime)
     PPNN              B
     DPNN              PI            30    VARYING
     DL                S             30    VARYING
     C                   EVAL      L = PSTR('Q')
     C                   CALLP     NOP()
     C                   RETURN    L
     PPNN              E
     PNOP              B
     DNOP              PI
     PNOP              E
