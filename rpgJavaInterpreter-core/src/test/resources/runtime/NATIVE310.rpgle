      * NATIVE310: a data structure passed by reference to a string
      * parameter of a procedure called in an expression, as in
      * DSPERF07. The old runtime gives the structure the value of
      * the parameter at the end of every call, as new storage: also
      * when the procedure does not change it; a structure assigned
      * from it before (EVAL SAV = ORD, a copy since issue #978)
      * keeps its values. A statement that reads a field of the structure
      * before the call stays on the old runtime (which reads it
      * before the call), one that reads it after the call does not.
      * Run by NativeRuntimeTest.structureByReference, which expects
      * the same output on both runtimes and checks which statements
      * of the main program run on the old runtime.
      *
      * RPG notes: see NATIVE309; a parameter without VALUE is passed
      * by reference: the procedure gives its value back to the
      * variable passed. DO 3 I ... ENDDO = a loop with I from 1 to 3.
     DORD              DS                  QUALIFIED
     D  QTA                           7  0
     D  PRZ                           9  2
     D  IMP                          11  2
     D  COD                          10
     DSAV              DS                  LIKEDS(ORD)
     DUNQ              DS
     D  UQTA                          7  0
     D  UPRZ                          9  2
     D  UIMP                         11  2
     D  UCOD                         10
     DSHO              DS
     D  SHA                           5
     DLNG              DS
     D  LNA                          40
     DCALC             PR            11  2
     D  O                            37
     DKEEP             PR             5  0
     D  O                            37
     DV                S             60    VARYING
     DI                S              5  0
     DN                S             11  2
     DTOT              S             11  2
     DR                S             80    VARYING
      * CALC 3 times (quantities 1 to 3, price 4): the amount and the
      * class written back into ORD. Expected: 24.00 12.00 BIG
     C     1             DO        3             I
     C                   EVAL      ORD.QTA = I
     C                   EVAL      ORD.PRZ = 4
     C                   EVAL      TOT = TOT + CALC(ORD)
     C                   ENDDO
     C                   EVAL      R = %CHAR(TOT) + ' ' + %CHAR(ORD.IMP)
     C                   EVAL      R = R + ' ' + ORD.COD
     C     R             DSPLY
      * ORD.QTA read after the call (native): 2 * 5 = 10.00 + 2.
      * Expected: 12.00
     C                   EVAL      ORD.QTA = 2
     C                   EVAL      ORD.PRZ = 5
     C                   EVAL      N = CALC(ORD) + ORD.QTA
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * ORD.IMP read before the call, which changes it: the old
      * runtime reads 10.00 (the previous amount), then CALC gives
      * 5.00 (delegated). Expected: 15.00 5.00
     C                   EVAL      ORD.QTA = 1
     C                   EVAL      N = ORD.IMP + CALC(ORD)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(ORD.IMP)
     C     R             DSPLY
      * The same with UNQ, whose fields are named without UNQ.: UIMP
      * read before the call (delegated). Expected: 9.00 6.00
     C                   EVAL      UIMP = 3
     C                   EVAL      UQTA = 2
     C                   EVAL      UPRZ = 3
     C                   EVAL      N = UIMP + CALC(UNQ)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(UIMP)
     C     R             DSPLY
      * SAV = ORD copies ORD; KEEP does not name its parameter, yet
      * ORD gets new storage back: SAV.QTA stays 1.
      * Expected: 9 1
     C                   EVAL      SAV = ORD
     C                   EVAL      I = KEEP(ORD)
     C                   EVAL      ORD.QTA = 9
     C                   EVAL      R = %CHAR(ORD.QTA) + ' '
     C                   EVAL      R = R + %CHAR(SAV.QTA)
     C     R             DSPLY
      * A shorter structure (5) gets back the first 5 of the 37
      * characters of the parameter (it keeps its length, jariko
      * issue 998); a longer
      * one (40) is cut to the parameter, and gets back its 37
      * characters completed with blanks to 40. V, a VARYING
      * string, takes all the characters of each.
      * Expected: 5 abcde 40 xyz
     C                   EVAL      SHA = 'abcde'
     C                   EVAL      I = KEEP(SHO)
     C                   EVAL      V = SHO
     C                   EVAL      R = %CHAR(%LEN(V)) + ' ' + SHA
     C                   EVAL      LNA = 'xyz'
     C                   EVAL      I = KEEP(LNG)
     C                   EVAL      V = LNG
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(V)) + ' '
     C                   EVAL      R = R + %TRIMR(LNA)
     C     R             DSPLY
     C                   SETON                                        LR
      * CALC: O into its LOC, amount = quantity * price, class 'BIG'
      * over 10 else 'SMALL', LOC back into O; returns the amount
     PCALC             B
     DCALC             PI            11  2
     D  O                            37
     DLOC              DS                  LIKEDS(ORD)
     C                   EVAL      LOC = O
     C                   EVAL      LOC.IMP = LOC.QTA * LOC.PRZ
     C                   IF        LOC.IMP > 10
     C                   EVAL      LOC.COD = 'BIG'
     C                   ELSE
     C                   EVAL      LOC.COD = 'SMALL'
     C                   ENDIF
     C                   EVAL      O = LOC
     C                   RETURN    LOC.IMP
     PCALC             E
      * KEEP: does not name O; returns 6
     PKEEP             B
     DKEEP             PI             5  0
     D  O                            37
     C                   RETURN    6
     PKEEP             E
