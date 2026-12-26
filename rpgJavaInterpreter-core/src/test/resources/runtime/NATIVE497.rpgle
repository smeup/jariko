      * NATIVE497: SORTA and EVAL of a whole array DS.FIELD in procedures
      * and next to calls of procedures. Run on both runtimes by
      * runtime/NativeRuntimeTest (wholeArraysOfQualifiedInProcedures).
      * RPG notes: see NATIVE495. P ... B and P ... E = begin and end of
      * a procedure (a method), PI = its return value and parameters, PR
      * = its declaration for the callers; the data it declares is its
      * own, new at every call.
     D MSG             S             52    VARYING
     D QA              DS                  QUALIFIED INZ
     D  I                            10I 0 DIM(3)
     D  T                             2    INZ('ZZ')
     D X               S             10I 0 DIM(3)
     D N               S             10I 0
     D GLOB            PR
     D LOCS            PR            10I 0
     D HIDE            PR            10I 0
     D SETS            PR            10I 0
     D  N                            10I 0 VALUE
     D LOOPED          PR
     D  A                             5    VALUE
      * The structure of the program, sorted and assigned in a procedure
     C                   EVAL      QA.I(1) = 3
     C                   EVAL      QA.I(2) = 1
     C                   EVAL      QA.I(3) = 2
     C                   CALLP     GLOB()
     C                   EVAL      MSG = 'GLOB'
     C                   EXSR      SHOW
      * A structure of the procedure, new at every call: 818
      * twice
     C                   EVAL      N = LOCS()
     C                   EVAL      N = N + LOCS()
     C                   EVAL      MSG = 'LOCS ' + %CHAR(N)
     C     MSG           DSPLY
      * One of the procedure with the name of the one of the program,
      * which keeps its values
     C                   EVAL      N = HIDE()
     C                   EVAL      MSG = 'HIDE ' + %CHAR(N)
     C                   EXSR      SHOW
      * SETS changes QA.I and gives back a number: the array on the left
      * of the sum is read before the call, assigned after it
     C                   EVAL      QA.I = SETS(4)
     C                   EVAL      MSG = 'CALL='
     C                   EXSR      SHOW
     C                   EVAL      QA.I += SETS(5)
     C                   EVAL      MSG = 'CALL+='
     C                   EXSR      SHOW
     C                   EVAL      X = QA.I
     C                   EVAL      X(1) = SETS(6)
     C                   EVAL      QA.I = X
     C                   EVAL      MSG = 'X'
     C                   EXSR      SHOW
      * In a procedure the old runtime runs
     C                   CALLP     LOOPED('A')
     C                   EVAL      MSG = 'LOOPED'
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * Shows the array of the program and the field after it
     C     SHOW          BEGSR
     C                   EVAL      MSG = MSG + ' ' + %CHAR(QA.I(1)) + ' '
     C                             + %CHAR(QA.I(2)) + ' '
     C                             + %CHAR(QA.I(3)) + ' ' + QA.T
     C     MSG           DSPLY
     C                   ENDSR
      * GLOB: 3 1 2 sorted, times ten, plus one, the last two exchanged
     P GLOB            B
     D GLOB            PI
     C                   SORTA     QA.I
     C                   EVAL      QA.I = QA.I * 10
     C                   EVAL      QA.I += 1
     C                   EVAL      %SUBARR(QA.I:2:1) = QA.I(3)
     P GLOB            E
      * LOCS: sorts its own array; the first element, always the same
     P LOCS            B
     D LOCS            PI            10I 0
     D LD              DS                  QUALIFIED INZ
     D  F                             1
     D  A                            10I 0 DIM(3)
     D  Z                            10I 0 DIM(3)
     C                   EVAL      LD.Z = LD.A
     C                   EVAL      LD.A = 9
     C                   EVAL      LD.A(3) = 4
     C                   SORTA     LD.A
     C                   EVAL      LD.Z += LD.A
     C                   EVAL      LD.Z = LD.Z + LD.A
     C                   EVAL      X = LD.Z
     C                   RETURN    X(1) * 100 + LD.Z(3)
     P LOCS            E
      * HIDE: its own QA
     P HIDE            B
     D HIDE            PI            10I 0
     D QA              DS                  QUALIFIED INZ
     D  I                            10I 0 DIM(3)
     C                   EVAL      QA.I = 6
     C                   EVAL      QA.I(1) = 8
     C                   SORTA     QA.I
     C                   RETURN    QA.I(3)
     P HIDE            E
      * SETS: writes the array of the program, then gives back N
     P SETS            B
     D SETS            PI            10I 0
     D  N                            10I 0 VALUE
     C                   EVAL      QA.I = 100
     C                   RETURN    N
     P SETS            E
      * LOOPED: RESET of a parameter leaves it to the old runtime, which
      * runs it; the loop makes the native runtime compile it alone
     P LOOPED          B
     D LOOPED          PI
     D  A                             5    VALUE
     D K               S              3  0
     D LQ              DS                  QUALIFIED INZ
     D  I                            10I 0 DIM(3)
     C                   FOR       K = 1 TO 2
     C                   RESET                   A
     C                   EVAL      LQ.I = 5
     C                   EVAL      LQ.I(1) = 7 + K
     C                   SORTA     LQ.I
     C                   EVAL      QA.I = LQ.I
     C                   ENDFOR
     P LOOPED          E
