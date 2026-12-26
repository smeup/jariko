      * NATIVE501: OCCUR in procedures, run by
      * NativeRuntimeTest.occurInProcedures, which expects the same output on
      * both runtimes with MODE 0 and the same error with the other values,
      * and checks which statements run on the old runtime (marked OLD).
      *
      * RPG notes: see NATIVE498. OCCURS(3) = the data structure has 3 copies
      * (occurrences); 2 OCCUR D1 makes the second one the current one, which
      * the names of its fields then mean, in the whole program. An indicator
      * after OCCUR (*IN50) goes on when there is no such occurrence; without
      * it the program fails. MODE is the parameter of the program (*ENTRY
      * PLIST).
     DD1               DS                  OCCURS(3)
     D F1                             5  0
     DH1               DS                  OCCURS(2) INZ
     D HF                             5  0
     DPLAIN            DS
     D PF                             5  0
     DMODE             S              2  0
     DX                S              9  0
     DBIG              S             12  0 INZ(9999999999)
     DDEC2             S              5  2 INZ(2)
     DR                S             50    VARYING
     DGO               PR             5  0
     D pN                             5  0 VALUE
     DTRY              PR              N
     D pN                             5  0 VALUE
     DSUM              PR             9  0
     DVIA              PR             5  0
     D pN                             5  0 VALUE
     DHIDE             PR
     DHGO              PR
     DNOTDS            PR
     DTOOBIG           PR
     DDECS             PR
     C     *ENTRY        PLIST
     C                   PARM                    MODE
      * The occurrences get 10, 20 and 30; GO makes one current and returns
      * its field: 20, then F1 of the main program is that of occurrence 2
     C                   FOR       X = 1 TO 3
     C     X             OCCUR     D1
     C                   EVAL      F1 = X * 10
     C                   ENDFOR
     C                   EVAL      X = GO(2)
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(F1)
     C     R             DSPLY
      * F1 read after the call: 30 + 30
     C                   EVAL      X = GO(3) + F1
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
      * OLD: F1 is read before the call that makes another occurrence current:
      * 30 + 10
     C                   EVAL      X = F1 + GO(1)
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
      * Occurrence 4 does not exist: *IN50 goes on and occurrence 1 stays; 0
      * neither; 3 exists
     C                   IF        TRY(4)
     C                   EVAL      R = 'none ' + %CHAR(F1)
     C     R             DSPLY
     C                   ENDIF
     C                   IF        TRY(0)
     C                   EVAL      R = 'none ' + %CHAR(F1)
     C     R             DSPLY
     C                   ENDIF
     C                   IF        NOT TRY(3)
     C                   EVAL      R = 'there ' + %CHAR(F1)
     C     R             DSPLY
     C                   ENDIF
      * A loop over the occurrences (60), and through another procedure (20)
     C                   EVAL      X = SUM()
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(VIA(2))
     C     R             DSPLY
      * OLD: HGO names H1, a data structure of the program, but the procedure
      * HIDE declares data of that name: the old runtime makes the call (11,
      * set in occurrence 2)
     C                   CALLP     HGO()
     C     2             OCCUR     H1
     C                   EVAL      R = %CHAR(HF)
     C     R             DSPLY
      * Failures: 1 no occurrence 4 and no indicator, 2 a data structure
      * without OCCURS, 3 a number too big, 4 a number with decimals (OLD), 5
      * HGO called by HIDE, whose H1, a number, the old runtime finds in place
      * of the data structure (OLD)
     C                   SELECT
     C                   WHEN      MODE = 1
     C                   EVAL      X = GO(4)
     C                   WHEN      MODE = 2
     C                   CALLP     NOTDS()
     C                   WHEN      MODE = 3
     C                   CALLP     TOOBIG()
     C                   WHEN      MODE = 4
     C                   CALLP     DECS()
     C                   WHEN      MODE = 5
     C                   CALLP     HIDE()
     C                   ENDSL
     C                   SETON                                        LR
      * GO: makes an occurrence current, returns its field
     PGO               B
     DGO               PI             5  0
     D pN                             5  0 VALUE
     C     pN            OCCUR     D1
     C                   RETURN    F1
     PGO               E
      * TRY: whether there is no such occurrence
     PTRY              B
     DTRY              PI              N
     D pN                             5  0 VALUE
     C                   SETOFF                                       50
     C     pN            OCCUR     D1                                   50
     C                   RETURN    *IN50
     PTRY              E
      * SUM: the sum of the field in all of them
     PSUM              B
     DSUM              PI             9  0
     DI                S              5  0
     DS                S              9  0
     C                   FOR       I = 1 TO 3
     C     I             OCCUR     D1
     C                   EVAL      S = S + F1
     C                   ENDFOR
     C                   RETURN    S
     PSUM              E
      * VIA: GO called by a procedure
     PVIA              B
     DVIA              PI             5  0
     D pN                             5  0 VALUE
     C                   RETURN    GO(pN)
     PVIA              E
      * HIDE: has its own H1
     PHIDE             B
     DHIDE             PI
     DH1               S              5  0
     C                   CALLP     HGO()
     PHIDE             E
      * HGO: OCCUR of H1, a field of its occurrence 2
     PHGO              B
     DHGO              PI
     C     2             OCCUR     H1
     C                   EVAL      HF = 11
     PHGO              E
      * NOTDS: OCCUR of a data structure without OCCURS
     PNOTDS            B
     DNOTDS            PI
     C     1             OCCUR     PLAIN
     PNOTDS            E
      * TOOBIG: an occurrence beyond an integer
     PTOOBIG           B
     DTOOBIG           PI
     C     BIG           OCCUR     D1
     PTOOBIG           E
      * DECS: an occurrence with decimals (2.00)
     PDECS             B
     DDECS             PI
     C     DEC2          OCCUR     D1
     PDECS             E
