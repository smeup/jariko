      * NATIVE361: binary fields with decimals (issue #988) and initial
      * values of data structures (issue #980), run by
      * NativeRuntimeTest.binaryDecimalsAndInitialValues, which expects the
      * same output on both runtimes (the values the old runtime gives since
      * the two issues were fixed on develop) and checks which statements
      * run on the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure, its fields on the lines below; 7B 2 = a binary
      * number of 7 digits, 2 of them decimals, held in 4 bytes; 5 0 = a
      * zoned number of 5 digits; 10I 0 = a 4-byte integer; a length alone
      * = a string; VARYING = of variable length; DIM(n) = an array of n
      * elements; INZ = initial value, INZ alone the default of the type;
      * QUALIFIED = fields named DS.FIELD; LIKEDS(X) = the fields of X);
      * C = code. P ... B and P ... E = start and end of a procedure (PR =
      * its prototype, PI = its interface; VALUE = a parameter by value).
      * EVAL = assignment; ADD = factor 2 added to the result; MOVE =
      * factor 2 over the right of the result; RESET = back to the initial
      * value; RETURN = the value of the procedure; %CHAR = number as text;
      * %LEN = length; 'A' + B = text A followed by B; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DGDS              DS                  QUALIFIED
     D  N                             5  0 INZ(7)
     D  C                             3    INZ('x')
     DDSB              DS                  INZ
     D  BF                            9B 3
     D  BA                            4B 1 DIM(3)
     DB72              S              7B 2
     DCH               S             10
     DR                S             60    VARYING
     DLOC              PR            60    VARYING
     DpK                              5  0 VALUE
     DLOCA             PR            60    VARYING
     DpK                              5  0 VALUE
      * A standalone binary 7B 2 keeps its decimals: assigned, added to,
      * multiplied, moved into a string (its 7 digits) and a string moved
      * into it (the 4 digits on the right).
      * Expected: B1 12345.67, B2 24691.34, B3 [   2469134], B4 24612.34
     C                   EVAL      B72 = 12345.67
     C                   EVAL      R = 'B1 ' + %CHAR(B72)
     C     R             DSPLY
     C                   ADD       0.01          B72
     C                   EVAL      B72 = (B72 - 0.01) * 2
     C                   EVAL      R = 'B2 ' + %CHAR(B72)
     C     R             DSPLY
     C                   MOVE      B72           CH
     C                   EVAL      R = 'B3 [' + CH + ']'
     C     R             DSPLY
     C                   MOVE      '1234'        B72
     C                   EVAL      R = 'B4 ' + %CHAR(B72)
     C     R             DSPLY
      * Binary fields with decimals of a data structure with INZ: BF
      * (9B 3) and the elements of BA (4B 1), zero at first, written and
      * read back; BF moved into a string.
      * Expected: D1 10.800 .0 12.3, D2 [ 000010800] (9 digits; the first
      * character of CH is the one MOVE B72 left there)
     C                   EVAL      BF = -1.5
     C                   EVAL      BA(2) = 12.3
     C                   EVAL      BF = BF + BA(2)
     C                   EVAL      R = 'D1 ' + %CHAR(BF) + ' '
     C                   EVAL      R = R + %CHAR(BA(1)) + ' '
     C                   EVAL      R = R + %CHAR(BA(2))
     C     R             DSPLY
     C                   MOVE      BF            CH
     C                   EVAL      R = 'D2 [' + CH + ']'
     C     R             DSPLY
      * LOC twice (it runs natively): its structures start from their
      * initial values at each call, whatever the previous call wrote (see
      * LOC below).
      * Expected (both calls, with 1.5 and 3.0 after the first |, the
      * last line on one line):
      * 1.25 0 0[   ]2 ab|1.5 2.25 9 zz|1.25 0
      *   |..ab  ..ab
     C                   EVAL      R = LOC(1)
     C     R             DSPLY
     C                   EVAL      R = LOC(2)
     C     R             DSPLY
      * LOCA twice (it runs on the old runtime: the native one does not
      * read the array fields of a structure local to a procedure), the
      * same for array fields (see LOCA below).
      * Expected (both calls, with 1.50 and 3.00 after the first |):
      * .00 0 2 ab ab|1.50 zz|.00 0 ab
     C                   EVAL      R = LOCA(1)
     C     R             DSPLY
     C                   EVAL      R = LOCA(2)
     C     R             DSPLY
     C                   SETON                                        LR
      * LOC: LT has INZ: BS (7B 2) from its own INZ, BZ zero; LL is
      * LIKEDS(GDS) INZ: the defaults of the types (0 and blanks), not the
      * INZ of GDS (7 and 'x'); LW.W, a varying field with INZ('ab'). It
      * shows them, writes some (BS + pK * 1.5 shown first, BS + pK, LL.N,
      * LW.W), shows them, then RESET LT and shows BS and BZ again. Last,
      * LV as a string: each element of its varying array W has length 2
      * (the 2 bytes x'0002' before its characters, shown as ..) and
      * 'ab'.
     PLOC              B
     DLOC              PI            60    VARYING
     DpK                              5  0 VALUE
     DLT               DS                  QUALIFIED INZ
     D  BS                            7B 2 INZ(1.25)
     D  BZ                            5  0
     DLL               DS                  LIKEDS(GDS) INZ
     DLW               DS                  QUALIFIED
     D  W                             4    VARYING INZ('ab')
     DLV               DS                  QUALIFIED
     D  W                             4    VARYING INZ('ab') DIM(2)
     DSV               S             12
     DOUT              S             60    VARYING
     C                   EVAL      OUT = %CHAR(LT.BS) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LT.BZ) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LL.N) + '['
     C                   EVAL      OUT = OUT + LL.C + ']'
     C                   EVAL      OUT = OUT + %CHAR(%LEN(LW.W))
     C                   EVAL      OUT = OUT + ' ' + LW.W + '|'
     C                   EVAL      OUT = OUT + %CHAR(pK * 1.5) + ' '
     C                   EVAL      LT.BS = LT.BS + pK
     C                   EVAL      LT.BZ = 5
     C                   EVAL      LL.N = 9
     C                   EVAL      LW.W = 'zz'
     C                   EVAL      OUT = OUT + %CHAR(LT.BS) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LL.N) + ' '
     C                   EVAL      OUT = OUT + LW.W + '|'
     C                   RESET                   LT
     C                   EVAL      OUT = OUT + %CHAR(LT.BS) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LT.BZ)
     C                   EVAL      SV = LV
     C                   EVAL      OUT = OUT + '|' + SV
     C                   RETURN    OUT
     PLOC              E
      * LOCA: LA has INZ: zeros in each element of its binary (BB, 7B 2)
      * and integer (IA) arrays; LV.W, a varying array with INZ('ab'), has
      * 'ab' in each element. It shows them, writes BB(1) = pK * 1.5 and
      * W(2), shows them, then RESET LA and LV and shows them again. IA is
      * not written: the old runtime stores an integer element of a data
      * structure array as its digits, not as an integer.
     PLOCA             B
     DLOCA             PI            60    VARYING
     DpK                              5  0 VALUE
     DLA               DS                  QUALIFIED INZ
     D  BB                            7B 2 DIM(2)
     D  IA                           10I 0 DIM(2)
     DLV               DS                  QUALIFIED
     D  W                             4    VARYING INZ('ab') DIM(2)
     DOUT              S             60    VARYING
     C                   EVAL      OUT = %CHAR(LA.BB(1)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LA.IA(2)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(%LEN(LV.W(1)))
     C                   EVAL      OUT = OUT + ' ' + LV.W(1) + ' '
     C                   EVAL      OUT = OUT + LV.W(2) + '|'
     C                   EVAL      LA.BB(1) = pK * 1.5
     C                   EVAL      LV.W(2) = 'zz'
     C                   EVAL      OUT = OUT + %CHAR(LA.BB(1)) + ' '
     C                   EVAL      OUT = OUT + LV.W(2) + '|'
     C                   RESET                   LA
     C                   RESET                   LV
     C                   EVAL      OUT = OUT + %CHAR(LA.BB(1)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LA.IA(2)) + ' '
     C                   EVAL      OUT = OUT + LV.W(2)
     C                   RETURN    OUT
     PLOCA             E
