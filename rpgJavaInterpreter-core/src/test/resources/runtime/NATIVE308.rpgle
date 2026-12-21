      * NATIVE308: a data structure assigned the result of a procedure
      * that returns another data structure of the program. The old
      * runtime returns the value the structure holds, so that after
      * EVAL DZ = GET() DZ holds the storage of DQ itself (as after
      * EVAL DZ = DQ, issue #978): a procedure that writes a field of
      * DQ changes DZ too. A statement that reads DZ and calls such a
      * procedure on its right must read DZ before the call, as the
      * old runtime does. Run by NativeRuntimeTest.sharedByReturn,
      * which expects the same output on both runtimes and checks
      * which statements of the main program run on the old runtime.
      *
      * RPG notes: see NATIVE307; LIKEDS(DQ) on a PR or PI line = the
      * procedure returns a structure of the layout of DQ.
     DDQ               DS
     D  QN                            4  0
     DDZ               DS
     D  ZN                            4  0
     DN                S              5  0
     DR                S             60    VARYING
     DGET              PR                  LIKEDS(DQ)
     DPQ               PR             4  0
     D  V                             4  0 VALUE
      * DZ = GET() (which returns DQ): DZ then holds the storage of
      * DQ (ZN 20). ZN read before PQ writes QN: 20 + 1.
      * Expected: 21 50
     C                   EVAL      QN = 20
     C                   EVAL      DZ = GET()
     C                   EVAL      N = ZN + PQ(50)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(ZN)
     C     R             DSPLY
     C                   SETON                                        LR
      * GET: returns DQ
     PGET              B
     DGET              PI                  LIKEDS(DQ)
     C                   RETURN    DQ
     PGET              E
      * PQ: writes QN (of DQ), returns 1
     PPQ               B
     DPQ               PI             4  0
     D  V                             4  0 VALUE
     C                   EVAL      QN = V
     C                   RETURN    1
     PPQ               E
