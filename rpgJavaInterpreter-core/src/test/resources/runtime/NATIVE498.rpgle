      * NATIVE498: fields of data structures passed by reference to
      * procedures, run by NativeRuntimeTest.fieldsByReference, which expects
      * the same output on both runtimes and that every call runs natively but
      * the ones marked OLD. The procedure gets a copy of the field; at the
      * end the copy goes back into the data structure, converted to the
      * field, only when it differs from the value passed (issue #957), into
      * the occurrence current at the call.
      *
      * RPG notes: fixed format, D = declarations, C = code, P = begin and end
      * of a procedure. DS = data structure, the fields below it are parts of
      * its bytes (OVERLAY: of the bytes of another field; QUALIFIED: named
      * DS.FIELD; OCCURS(2): two copies, OCCUR chooses the one the fields
      * name; LIKEDS: the fields of another one). S/P/I/B/N after a length =
      * zoned, packed, integer, binary, indicator. PR = prototype of a
      * procedure, PI = its parameters. CALLP calls a procedure, DSPLY prints
      * R, the output the test checks, SETON LR ends the program. The
      * procedures are at the end, each one says what it does.
     DD1               DS
     D ZN                             5S 2
     D PK                             5P 2
     D IN                            10I 0
     D BN                             9B 0
     D CH                             6
     D OV                             2    OVERLAY(CH:3)
     D VC                             8    VARYING
     D FL                              N
     DD2               DS                  LIKEDS(D1)
     DQ1               DS                  QUALIFIED INZ
     D QN                             5  0
     D QC                             4
     D QA                             3  0 DIM(3)
     DQ2               DS                  LIKEDS(Q1) INZ
     DO1               DS                  OCCURS(2) INZ
     D ON                             5  0
     D OA                             3  0 DIM(3)
     DDA               DS
     D A1                             3
     D A2                             3
     DG                S              9  0
     DX                S              9  0
     DR                S            100    VARYING
     DADD1             PR
     D pN                             5  2
     DADDI             PR
     D pN                            10I 0
     DCUT              PR
     D pN                             5  0
     DSKIP             PR
     D pN                             5  0
     DSET3             PR
     D pS                             3
     DSET9             PR
     D pS                             9
     DREAD9            PR
     D pS                             9
     DADDV             PR
     D pV                             9    VARYING
     DFLIP             PR
     D pB                              N
     DBOTH             PR
     D pA                             4
     D pB                             2
     DNEWDS            PR
     D pN                             5  2
     DDIRECT           PR
     D pN                             5  2
     DOCC              PR
     D pN                             5  0
     DARR              PR
     D pA                             3  0 DIM(3)
     DARRD             PR
     D pA                             3  0 DIM(3)
     DNEXT             PR             7  0
     D pN                             5  0
     DLEN              PR             5  0
     D pS                             6
     DTWO              PR             5  0
     D pS                             3
     D pD                             6
     DOWT              PR             5  0
     D pD                             6
     D pS                             3
     DOPT              PR
     D pN                             5  0 OPTIONS(*NOPASS)
     D pM                             5  0 OPTIONS(*NOPASS)
     DBYVAL            PR
     D pN                             5  0 VALUE
     D pS                             6    CONST
     DLOCALS           PR
     DREC              PR
     D pN                             5  0
     DGLOBALS          PR
      * Numbers of every kind, 1 added: 2.50 3.50 5 6
     C                   EVAL      ZN = 1.5
     C                   EVAL      PK = 2.5
     C                   EVAL      IN = 4
     C                   EVAL      BN = 5
     C                   CALLP     ADD1(ZN)
     C                   CALLP     ADD1(PK)
     C                   CALLP     ADDI(IN)
     C                   CALLP     ADDI(BN)
     C                   EVAL      R = %CHAR(ZN) + ' ' + %CHAR(PK)
     C                   EVAL      R = R + ' ' + %CHAR(IN) + ' ' + %CHAR(BN)
     C     R             DSPLY
      * A parameter without decimals: the value passed, 2.50, is cut to 2,
      * which differs from 2.50 and goes back, also when the procedure never
      * names it (3.50 becomes 3.00)
     C                   CALLP     CUT(ZN)
     C                   CALLP     SKIP(PK)
     C                   EVAL      R = %CHAR(ZN) + ' ' + %CHAR(PK)
     C     R             DSPLY
      * Strings: a shorter parameter changes only its characters (xyzdef), a
      * longer one comes back cut to the field; READ9 changes nothing; OV
      * covers characters 3 and 4 of CH; the varying field gets longer
     C                   EVAL      CH = 'abcdef'
     C                   EVAL      VC = 'v'
     C                   CALLP     SET3(CH)
     C                   EVAL      R = CH + '|' + OV
     C     R             DSPLY
     C                   CALLP     SET9(OV)
     C                   CALLP     READ9(CH)
     C                   CALLP     ADDV(VC)
     C                   CALLP     ADDV(CH)
     C                   EVAL      R = CH + '|' + VC + '|'
     C                   EVAL      R = R + %CHAR(%LEN(VC)) + %CHAR(G)
     C     R             DSPLY
      * An indicator field: off, then on
     C                   EVAL      FL = *OFF
     C                   CALLP     FLIP(FL)
     C                   IF        FL
     C                   EVAL      R = 'on'
     C     R             DSPLY
     C                   ENDIF
      * Two fields over the same bytes: CH gets 1234, then OV its ZZ over
      * characters 3 and 4: 12ZZ
     C                   CALLP     BOTH(CH:OV)
     C                   EVAL      R = CH + '|'
     C     R             DSPLY
      * The procedure gives D1 other bytes (those of D2, ZN 40.00) while the
      * copy of ZN, 2.00, becomes 4.00: it goes into D1 as it is then
     C                   EVAL      D2 = D1
     C                   EVAL      D2.ZN = 40
     C                   EVAL      D2.CH = 'second'
     C                   CALLP     NEWDS(ZN)
     C                   EVAL      R = %CHAR(ZN) + ' ' + CH
     C     R             DSPLY
      * The procedure writes the field itself, 77: kept, since the copy did
      * not change
     C                   CALLP     DIRECT(ZN)
     C                   EVAL      R = %CHAR(ZN)
     C     R             DSPLY
      * DS.FIELD: only the data structure named changes (Q2 has the fields of
      * Q1)
     C                   EVAL      Q1.QN = 1
     C                   EVAL      Q2.QN = 50
     C                   CALLP     OPT(Q2.QN)
     C                   CALLP     SET3(Q2.QC)
     C                   CALLP     ARR(Q2.QA)
     C                   EVAL      R = %CHAR(Q1.QN) + ' '
     C                   EVAL      R = R + %CHAR(Q2.QN) + Q2.QC
     C                   EVAL      R = R + %CHAR(Q1.QA(2)) + %CHAR(Q2.QA(2))
     C     R             DSPLY
      * The procedure writes the array itself: kept, and its copy still has 0
      * in element 1 (G)
     C                   CALLP     ARRD(Q1.QA)
     C                   EVAL      R = %CHAR(Q1.QA(1)) + ' ' + %CHAR(G)
     C     R             DSPLY
      * Occurrence 2: the copy, 21, goes over the 120 the procedure wrote to
      * the field itself; occurrence 1 stays 0
     C     2             OCCUR     O1
     C                   EVAL      ON = 20
     C                   CALLP     OCC(ON)
     C                   CALLP     ARR(OA)
     C                   EVAL      R = %CHAR(ON) + ' ' + %CHAR(OA(2))
     C     R             DSPLY
     C     1             OCCUR     O1
     C                   EVAL      R = %CHAR(ON) + ' ' + %CHAR(OA(2))
     C     R             DSPLY
      * In expressions: QN 1 becomes 2, then 20 + 2 (read after the call) =
      * 22; then 30 + 40 of two calls; OLD: read before a call that changes
      * it, 4 + 50
     C                   EVAL      X = NEXT(Q1.QN) + Q1.QN
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     C                   EVAL      X = NEXT(Q1.QN) + NEXT(Q1.QN)
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
     C                   EVAL      X = Q1.QN + NEXT(Q1.QN)
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
      * A string field the procedure also writes: the copy keeps the 6
      * characters passed, the change of the field stays
     C                   EVAL      CH = 'sixsix'
     C                   EVAL      X = LEN(CH)
     C                   EVAL      R = %CHAR(X) + CH + '|'
     C     R             DSPLY
      * OLD: ON, of occurrence 1, read before the call that changes it: 0 + 10
     C                   EVAL      X = ON + NEXT(ON)
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
      * OLD: a data structure and a field of it get their values back in the
      * order of the parameters: the last one stays (abcdef, then 123xyz)
     C                   EVAL      X = TWO(A2:DA)
     C     DA            DSPLY
     C                   EVAL      X = OWT(DA:A2)
     C     DA            DSPLY
      * By value and CONST: nothing goes back
     C                   CALLP     BYVAL(Q1.QN:CH)
     C                   EVAL      R = R + %CHAR(Q1.QN)
     C     R             DSPLY
      * Fields of data structures of the procedure, and a procedure that calls
      * itself with one: 3 and its calls
     C                   CALLP     LOCALS()
     C                   EVAL      Q1.QN = 3
     C                   CALLP     REC(Q1.QN)
     C                   EVAL      R = %CHAR(Q1.QN)
     C     R             DSPLY
      * Fields of the program passed by a procedure
     C     2             OCCUR     O1
     C                   CALLP     GLOBALS()
     C                   EVAL      R = %CHAR(ZN) + ' ' + Q1.QC
     C                   EVAL      R = R + ' ' + %CHAR(ON) + ' ' + %CHAR(OA(2))
     C                   EVAL      R = R + ' ' + %CHAR(X) + ' ' + %CHAR(Q1.QN)
     C     R             DSPLY
     C                   SETON                                        LR
      * ADD1: 1 added to a parameter with 2 decimals
     PADD1             B
     DADD1             PI
     D pN                             5  2
     C                   EVAL      pN = pN + 1
     PADD1             E
      * ADDI: 1 added to an integer parameter
     PADDI             B
     DADDI             PI
     D pN                            10I 0
     C                   EVAL      pN = pN + 1
     PADDI             E
      * CUT: only reads its parameter without decimals
     PCUT              B
     DCUT              PI
     D pN                             5  0
     C                   EVAL      G = pN
     PCUT              E
      * SKIP: never names its parameter
     PSKIP             B
     DSKIP             PI
     D pN                             5  0
     C                   EVAL      G = 1
     PSKIP             E
      * SET3: a parameter of 3 characters set
     PSET3             B
     DSET3             PI
     D pS                             3
     C                   EVAL      pS = 'xyz'
     PSET3             E
      * SET9: a parameter of 9 characters, # added
     PSET9             B
     DSET9             PI
     D pS                             9
     C                   EVAL      pS = %TRIM(pS) + '#'
     PSET9             E
      * READ9: only reads a parameter of 9 characters
     PREAD9            B
     DREAD9            PI
     D pS                             9
     C                   EVAL      G = %LEN(%TRIM(pS))
     PREAD9            E
      * ADDV: + added to a varying parameter
     PADDV             B
     DADDV             PI
     D pV                             9    VARYING
     C                   EVAL      pV = pV + '+'
     PADDV             E
      * FLIP: an indicator turned to the other value
     PFLIP             B
     DFLIP             PI
     D pB                              N
     C                   EVAL      pB = NOT pB
     PFLIP             E
      * BOTH: both parameters set, the first one first
     PBOTH             B
     DBOTH             PI
     D pA                             4
     D pB                             2
     C                   EVAL      pA = '1234'
     C                   EVAL      pB = 'ZZ'
     PBOTH             E
      * NEWDS: D1 gets the content of D2, then the parameter is doubled
     PNEWDS            B
     DNEWDS            PI
     D pN                             5  2
     C                   EVAL      D1 = D2
     C                   EVAL      pN = pN * 2
     PNEWDS            E
      * DIRECT: writes the field of the program, not its parameter
     PDIRECT           B
     DDIRECT           PI
     D pN                             5  2
     C                   EVAL      ZN = 77
     PDIRECT           E
      * OCC: 1 added to the parameter, 100 to the field itself
     POCC              B
     DOCC              PI
     D pN                             5  0
     C                   EVAL      pN = pN + 1
     C                   EVAL      ON = ON + 100
     POCC              E
      * ARR: 5 added to element 2 of its array
     PARR              B
     DARR              PI
     D pA                             3  0 DIM(3)
     C                   EVAL      pA(2) = pA(2) + 5
     PARR              E
      * ARRD: writes element 1 of the array of the program, reads its copy
     PARRD             B
     DARRD             PI
     D pA                             3  0 DIM(3)
     C                   EVAL      Q1.QA(1) = 9
     C                   EVAL      G = pA(1)
     PARRD             E
      * NEXT: 1 added to its parameter, 10 times that returned
     PNEXT             B
     DNEXT             PI             7  0
     D pN                             5  0
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN * 10
     PNEXT             E
      * LEN: the length of its parameter; writes the field CH too
     PLEN              B
     DLEN              PI             5  0
     D pS                             6
     C                   EVAL      CH = 'long'
     C                   RETURN    %LEN(%TRIM(pS))
     PLEN              E
      * TWO: sets a field, then the whole data structure it is in
     PTWO              B
     DTWO              PI             5  0
     D pS                             3
     D pD                             6
     C                   EVAL      pS = 'xyz'
     C                   EVAL      pD = 'abcdef'
     C                   RETURN    1
     PTWO              E
      * OWT: the same parameters in the other order
     POWT              B
     DOWT              PI             5  0
     D pD                             6
     D pS                             3
     C                   EVAL      pS = 'xyz'
     C                   EVAL      pD = '123456'
     C                   RETURN    1
     POWT              E
      * OPT: its first parameter gets the number of parameters
     POPT              B
     DOPT              PI
     D pN                             5  0 OPTIONS(*NOPASS)
     D pM                             5  0 OPTIONS(*NOPASS)
     C                   EVAL      pN = %PARMS
     POPT              E
      * BYVAL: a parameter by value and a constant one: nothing goes back
     PBYVAL            B
     DBYVAL            PI
     D pN                             5  0 VALUE
     D pS                             6    CONST
     C                   EVAL      pN = pN + 1
     C                   EVAL      R = %CHAR(pN) + pS
     PBYVAL            E
      * LOCALS: fields of its own data structures, named alone and as
      * DS.FIELD; LD shows the 5 characters of LN, those of LC and 3 for each
      * element of LA
     PLOCALS           B
     DLOCALS           PI
     DLD               DS                  INZ
     D LN                             5  2
     D LC                             5    INZ('loc')
     D LA                             3  0 DIM(3)
     DLQ               DS                  QUALIFIED INZ
     D I                             10I 0
     D W                              3  0 DIM(3)
     D M                              5  0
     C                   EVAL      LN = 1
     C                   CALLP     ADD1(LN)
     C                   CALLP     SET3(LC)
     C                   EVAL      LQ.I = 8
     C                   CALLP     ADDI(LQ.I)
     C                   CALLP     ARR(LA)
     C                   CALLP     ARR(LQ.W)
     C                   EVAL      X = NEXT(LQ.M) + LQ.M
     C                   EVAL      R = %CHAR(LN) + LC + %CHAR(LQ.I)
     C                   EVAL      R = R + ' ' + %CHAR(LQ.W(2)) + '|' + LD
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C     R             DSPLY
     PLOCALS           E
      * REC: calls itself with a field of its own data structure: each call
      * has its own
     PREC              B
     DREC              PI
     D pN                             5  0
     DRQ               DS                  QUALIFIED INZ
     D K                              5  0
     C                   EVAL      RQ.K = pN
     C                   IF        pN > 0
     C                   EVAL      RQ.K = RQ.K - 1
     C                   CALLP     REC(RQ.K)
     C                   EVAL      pN = pN * 10 + RQ.K
     C                   ENDIF
     PREC              E
      * GLOBALS: fields of the program passed by a procedure
     PGLOBALS          B
     DGLOBALS          PI
     C                   CALLP     ADD1(ZN)
     C                   CALLP     SET3(Q1.QC)
     C                   CALLP     OCC(ON)
     C                   CALLP     ARR(OA)
     C                   EVAL      X = NEXT(Q1.QN) + Q1.QN
     PGLOBALS          E
