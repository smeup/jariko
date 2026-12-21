      * NATIVE305: whole data structures of the program moved inside
      * procedures: EVAL of a structure into another and into a
      * string, MOVEL of a string into a structure, by a procedure
      * with no variables of its own (CPY) and by one with its own
      * BUF, which hides the BUF of the program (LOC). Run by
      * NativeRuntimeTest.wholeStructureInProcedures, which expects
      * the same output on both runtimes and checks which statements
      * of the main program run on the old runtime.
      * 
      * RPG notes: see NATIVE303 and NATIVE304; for procedures (PR,
      * PI, P ... B / P ... E, CALLP) see NATIVE295.
     DREC              DS
     D  RK                            4
     D  RN                            3  0
     DSAV              DS                  LIKEDS(REC)
     DBUF              S             10
     DR                S             60    VARYING
     DCPY              PR
     DLOC              PR
      * CPY: SAV = REC shares the storage of REC, BUF = REC copies it,
      * MOVEL gives REC new storage (zzcd), so SAV.RN = 34 changes
      * SAV only. Expected: abcd 34 abcd012 zzcd 12
     C                   EVAL      RK = 'abcd'
     C                   EVAL      RN = 12
     C                   CALLP     CPY()
     C                   EVAL      R = SAV.RK + ' ' + %CHAR(SAV.RN) + ' '
     C                   EVAL      R = R + %TRIMR(BUF)
     C                   EVAL      R = R + ' ' + RK + ' ' + %CHAR(RN)
     C     R             DSPLY
      * LOC: REC into its own BUF, which then goes into SAV; the BUF
      * of the program does not change. Expected: zzcd012 zzcd 12 abcd
     C                   CALLP     LOC()
     C                   EVAL      R = R + ' ' + SAV.RK + ' '
     C                   EVAL      R = R + %CHAR(SAV.RN) + ' '
     C                   EVAL      R = R + %SUBST(BUF:1:4)
     C     R             DSPLY
     C                   SETON                                        LR
     PCPY              B
     DCPY              PI
     C                   EVAL      SAV = REC
     C                   EVAL      BUF = REC
     C                   MOVEL     'zz'          REC
     C                   EVAL      SAV.RN = 34
     PCPY              E
     PLOC              B
     DLOC              PI
     DBUF              S             10
     C                   EVAL      BUF = REC
     C                   MOVEL     BUF           SAV
     C                   EVAL      R = %TRIMR(BUF)
     PLOC              E
