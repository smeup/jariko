      * Checks a program that holds no variable natively runs natively
      * when it has file statements the native runtime runs: here a
      * CHAIN and a SETLL with literal keys, whose indicators decide
      * what is displayed (indicators stay in the old runtime, the
      * record fields are never named). Before NATIVE466 such a program
      * ran all on the old runtime. Run by
      * NativeFileDBTest.fileStatementsOfAProgramHoldingNothing on table
      * NATF457 (records ABA 1 ABA1, ABC 1 ABC1, ABC 12 ABC12, XYZ 1
      * XYZ1, keyed by KY1TST, KY2TST), which expects the same output on
      * both runtimes and the program compiled natively, with no
      * statement left to the old runtime.
      * RPG notes: see NATIVE457 (F = file declaration, factor 1 of a
      * file operation = its key, columns 71-76 = the indicators it
      * sets: CHAIN 71-72 not found, SETLL 75-76 a record with that key
      * exists; *INnn = that indicator, IF/ELSE/ENDIF = a condition,
      * DSPLY = the output the test asserts on, SETON LR = end of
      * program).
      * Expected: "FOUND" (CHAIN on ABC), "NOT FOUND" (CHAIN on NONE),
      * "EQ=1" (SETLL on XYZ), "EQ=0" (SETLL on XYA)
     FNATF457   IF   E           K DISK
     C     'ABC'         CHAIN     NATF457                            50
     C                   EXSR      SHOWFOUND
     C     'NONE'        CHAIN     NATF457                            50
     C                   EXSR      SHOWFOUND
     C     'XYZ'         SETLL     NATF457                                51
     C                   EXSR      SHOWEQUAL
     C     'XYA'         SETLL     NATF457                                51
     C                   EXSR      SHOWEQUAL
     C                   SETON                                        LR
      * SHOWFOUND: FOUND or NOT FOUND by the indicator 50 of CHAIN
     C     SHOWFOUND     BEGSR
     C                   IF        *IN50
     C     'NOT FOUND'   DSPLY
     C                   ELSE
     C     'FOUND'       DSPLY
     C                   ENDIF
     C                   ENDSR
      * SHOWEQUAL: EQ=1 or EQ=0 by the indicator 51 of SETLL
     C     SHOWEQUAL     BEGSR
     C                   IF        *IN51
     C     'EQ=1'        DSPLY
     C                   ELSE
     C     'EQ=0'        DSPLY
     C                   ENDIF
     C                   ENDSR
