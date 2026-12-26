      * STATICREF: STATIC data of a procedure passed by reference to other
      * procedures, which change it: it gets the new value, as any other
      * variable of the procedure, and keeps it for the next call. Run by
      * InterpreterTest.executeSTATICREF, and on both runtimes by
      * NativeRuntimeTest.staticDataGivenBack.
      * The expected values are the output of this program on IBM i 7.5: a
      * parameter passed by reference is the variable itself.
      *
      * RPG notes: fixed format, H = options (DFTACTGRP(*NO): IBM i needs it to
      * compile procedures), D = declarations, C = code, P = begin (B) and
      * end (E) of a procedure. PR = prototype of a procedure, PI = its
      * parameters, S = a variable, DS = a data structure, the fields below it
      * are parts of it (QUALIFIED: named DS.FIELD; OCCURS(2): two copies,
      * OCCUR chooses the one the fields name; LIKEDS: the fields of another
      * one). STATIC = the variable is initialized (INZ) once and keeps its
      * value from call to call. S/P/N after a length = zoned, packed,
      * indicator. CALLP calls a procedure, DSPLY prints R, the output the
      * test checks, SETON LR ends the program. Each procedure says what it
      * does, those that show something also what the test expects.
      * CNT is also STATIC data of NUM and of OTHER, and a local of CALLER:
      * here it is a variable of the program, which must stay 100.
     H DFTACTGRP(*NO) ACTGRP(*NEW)
     DCNT              S              5P 0 INZ(100)
     DR                S            100    VARYING
     DTMPL             DS                  QUALIFIED
     D N                              5S 0
     D C                              4
     DNUM              PR
     DOTHER            PR
     DCALLER           PR
     DCONV             PR
     DLOOP5            PR
     DSTRS             PR
     DIND              PR
     DARR              PR
     DWHOLE            PR
     DFLD              PR
     DQFLD             PR
     DOCC              PR
     DADD1             PR
     D pN                             5P 0
     DADD1Z            PR
     D pN                             5S 0
     DKEEP             PR
     D pN                             5P 0
     DPASSON           PR
     D pN                             5P 0
     DSET3             PR
     D pS                             3
     DSET9             PR
     D pS                             9
     DADDV             PR
     D pV                             9    VARYING
     DFLIP             PR
     D pB                              N
     DBUMP             PR
     D pA                             3P 0 DIM(3)
     DCHDS             PR
     D pD                             9
     DREC              PR
     D pLevel                         5P 0 VALUE
     DDOWN             PR
     D pN                             5P 0
     D pLevel                         5P 0 VALUE
     DNEXT             PR             7P 0
     D pN                             5P 0
      * Main program: NUM twice, its CNT goes on from the first call,
      * and so does the STATIC data of the others
     C                   CALLP     NUM()
     C                   CALLP     NUM()
     C                   CALLP     OTHER()
     C                   CALLP     CALLER()
     C                   CALLP     NUM()
     C                   CALLP     CONV()
     C                   CALLP     CONV()
     C                   CALLP     LOOP5()
     C                   CALLP     REC(3)
     C                   CALLP     REC(2)
     C                   CALLP     STRS()
     C                   CALLP     STRS()
     C                   CALLP     IND()
     C                   CALLP     IND()
     C                   CALLP     ARR()
     C                   CALLP     ARR()
      * The procedures with data structures are called once: jariko ignores
      * STATIC on a data structure, which starts again at every call
     C                   CALLP     WHOLE()
     C                   CALLP     FLD()
     C                   CALLP     QFLD()
     C                   CALLP     OCC()
      * the variable of the program was never changed: 100
     C                   EVAL      R = 'main ' + %CHAR(CNT)
     C     R             DSPLY
     C                   SETON                                        LR
      * ADD1: 1 added to its parameter
     PADD1             B
     DADD1             PI
     D pN                             5P 0
     C                   EVAL      pN = pN + 1
     PADD1             E
      * ADD1Z: 1 added to a zoned parameter
     PADD1Z            B
     DADD1Z            PI
     D pN                             5S 0
     C                   EVAL      pN = pN + 1
     PADD1Z            E
      * KEEP: only reads its parameter, nothing goes back
     PKEEP             B
     DKEEP             PI
     D pN                             5P 0
     C                   EVAL      R = %CHAR(pN)
     PKEEP             E
      * PASSON: passes its own parameter on by reference, twice
     PPASSON           B
     DPASSON           PI
     D pN                             5P 0
     C                   CALLP     ADD1(pN)
     C                   CALLP     ADD1(pN)
     PPASSON           E
      * NEXT: 1 added to its parameter, 10 times the new value returned
     PNEXT             B
     DNEXT             PI             7P 0
     D pN                             5P 0
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN * 10
     PNEXT             E
      * SET3: a parameter of 3 characters set
     PSET3             B
     DSET3             PI
     D pS                             3
     C                   EVAL      pS = 'xyz'
     PSET3             E
      * SET9: a parameter of 9 characters, # added after the text
     PSET9             B
     DSET9             PI
     D pS                             9
     C                   EVAL      pS = %TRIM(pS) + '#'
     PSET9             E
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
      * BUMP: the first element + 1, the last one + 10
     PBUMP             B
     DBUMP             PI
     D pA                             3P 0 DIM(3)
     C                   EVAL      pA(1) = pA(1) + 1
     C                   EVAL      pA(3) = pA(3) + 10
     PBUMP             E
      * CHDS: gets the bytes of a data structure like TMPL as a string (5
      * digits of N, 4 characters of C) and puts a * before C
     PCHDS             B
     DCHDS             PI
     D pD                             9
     C                   EVAL      pD = %SUBST(pD:1:5) + '*' +
     C                                  %SUBST(pD:6:3)
     PCHDS             E
      * NUM: CNT changed by CALLP, by a call in an expression (read again
      * after it), and through another procedure; KEEP changes nothing. The
      * first call starts from 7: 8, then 9 + 90 = 99, then 11; the next ones:
      * 12, 143, 15 and 16, 187, 19 and 20, 231, 23
     PNUM              B
     DNUM              PI
     DCNT              S              5P 0 STATIC INZ(7)
     DX                S              7P 0
     C                   CALLP     ADD1(CNT)
     C                   EVAL      R = 'num ' + %CHAR(CNT)
     C     R             DSPLY
     C                   EVAL      X = NEXT(CNT) + CNT
     C                   EVAL      R = 'num ' + %CHAR(X)
     C     R             DSPLY
     C                   CALLP     PASSON(CNT)
     C                   CALLP     KEEP(CNT)
     C                   EVAL      R = 'num ' + %CHAR(CNT)
     C     R             DSPLY
     PNUM              E
      * OTHER: STATIC data of the same name as the one of NUM: 51
     POTHER            B
     DOTHER            PI
     DCNT              S              5P 0 STATIC INZ(50)
     C                   CALLP     ADD1(CNT)
     C                   EVAL      R = 'other ' + %CHAR(CNT)
     C     R             DSPLY
     POTHER            E
      * CALLER: a local that is not STATIC with that name, which the NUM it
      * calls must not change: 2
     PCALLER           B
     DCALLER           PI
     DCNT              S              5P 0 INZ(1)
     C                   CALLP     ADD1(CNT)
     C                   CALLP     NUM()
     C                   EVAL      R = 'caller ' + %CHAR(CNT)
     C     R             DSPLY
     PCALLER           E
      * CONV: a zoned variable passed to a zoned parameter: 4, then 5
     PCONV             B
     DCONV             PI
     DZN               S              5S 0 STATIC INZ(3)
     C                   CALLP     ADD1Z(ZN)
     C                   EVAL      R = 'conv ' + %CHAR(ZN)
     C     R             DSPLY
     PCONV             E
      * LOOP5: in a loop, 1 added 5 times: 5
     PLOOP5            B
     DLOOP5            PI
     DT                S              5P 0 STATIC
     DK                S              5P 0
     C                   FOR       K = 1 TO 5
     C                   CALLP     ADD1(T)
     C                   ENDFOR
     C                   EVAL      R = 'loop ' + %CHAR(T)
     C     R             DSPLY
     PLOOP5            E
      * REC: runs pLevel times inside itself, all the calls share TOT, each one
      * adds 1 and the last one 1 more through DOWN. Each shows TOT at its
      * end, when all the additions are done: REC(3) shows 4 three times,
      * REC(2) then shows 7 twice
     PREC              B
     DREC              PI
     D pLevel                         5P 0 VALUE
     DTOT              S              5P 0 STATIC
     C                   CALLP     ADD1(TOT)
     C                   IF        pLevel > 1
     C                   CALLP     REC(pLevel - 1)
     C                   ELSE
     C                   CALLP     DOWN(TOT: 3)
     C                   ENDIF
     C                   EVAL      R = 'rec ' + %CHAR(TOT)
     C     R             DSPLY
     PREC              E
      * DOWN: passes its parameter on to itself, the last call adds 1
     PDOWN             B
     DDOWN             PI
     D pN                             5P 0
     D pLevel                         5P 0 VALUE
     C                   IF        pLevel > 1
     C                   CALLP     DOWN(pN: pLevel - 1)
     C                   ELSE
     C                   EVAL      pN = pN + 1
     C                   ENDIF
     PDOWN             E
      * STRS: a string of 5 characters passed to a parameter of 3 (its last 2
      * stay), one of 9 to one of 9, a varying one: xyzde, ab#, v+,
      * then one more # and +
     PSTRS             B
     DSTRS             PI
     DF5               S              5    STATIC INZ('abcde')
     DF9               S              9    STATIC INZ('ab')
     DV                S              9    VARYING STATIC INZ('v')
     C                   CALLP     SET3(F5)
     C                   CALLP     SET9(F9)
     C                   CALLP     ADDV(V)
     C                   EVAL      R = '[' + F5 + '][' + F9 + '][' + V + ']'
     C     R             DSPLY
     PSTRS             E
      * IND: an indicator: on, then off
     PIND              B
     DIND              PI
     DB                S               N   STATIC
     C                   CALLP     FLIP(B)
     C                   IF        B
     C                   EVAL      R = 'on'
     C     R             DSPLY
     C                   ELSE
     C                   EVAL      R = 'off'
     C     R             DSPLY
     C                   ENDIF
     PIND              E
      * ARR: a whole array: 1 0 10, then 2 0 20
     PARR              B
     DARR              PI
     DA                S              3P 0 DIM(3) STATIC
     C                   CALLP     BUMP(A)
     C                   EVAL      R = %CHAR(A(1)) + ' ' + %CHAR(A(2)) + ' ' +
     C                                  %CHAR(A(3))
     C     R             DSPLY
     PARR              E
      * WHOLE: a whole data structure, N set here, C by the call: 1 *
     PWHOLE            B
     DWHOLE            PI
     DW                DS                  LIKEDS(TMPL) STATIC INZ
     C                   EVAL      W.N = W.N + 1
     C                   CALLP     CHDS(W)
     C                   EVAL      R = %CHAR(W.N) + ' ' + W.C
     C     R             DSPLY
     PWHOLE            E
      * FLD: fields named without their data structure: a number, a string, an
      * array: 1 [xyz ] 10
     PFLD              B
     DFLD              PI
     DFD               DS                  STATIC INZ
     D FN                             5P 0
     D FC                             4
     D FA                             3P 0 DIM(3)
     C                   CALLP     ADD1(FN)
     C                   CALLP     SET3(FC)
     C                   CALLP     BUMP(FA)
     C                   EVAL      R = %CHAR(FN) + ' [' + FC + '] ' +
     C                                  %CHAR(FA(3))
     C     R             DSPLY
     PFLD              E
      * QFLD: fields named DS.FIELD, of a QUALIFIED data structure (a number
      * and an array) and of one LIKEDS, changed twice: 1 10 2
     PQFLD             B
     DQFLD             PI
     DQ                DS                  QUALIFIED STATIC INZ
     D N                              5P 0
     D A                              3P 0 DIM(3)
     DL                DS                  LIKEDS(TMPL) STATIC INZ
     C                   CALLP     ADD1(Q.N)
     C                   CALLP     BUMP(Q.A)
     C                   CALLP     ADD1Z(L.N)
     C                   CALLP     ADD1Z(L.N)
     C                   EVAL      R = %CHAR(Q.N) + ' ' + %CHAR(Q.A(3)) +
     C                                  ' ' + %CHAR(L.N)
     C     R             DSPLY
     PQFLD             E
      * OCC: a field of the second occurrence: 1, the first one stays 0
     POCC              B
     DOCC              PI
     DO                DS                  OCCURS(2) STATIC INZ
     D ON                             5P 0
     C     2             OCCUR     O
     C                   CALLP     ADD1(ON)
     C                   EVAL      R = 'occ ' + %CHAR(ON)
     C     R             DSPLY
     C     1             OCCUR     O
     C                   EVAL      R = 'occ ' + %CHAR(ON)
     C     R             DSPLY
     POCC              E
