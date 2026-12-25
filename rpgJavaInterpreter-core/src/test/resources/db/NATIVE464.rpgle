      * Checks the file statements of procedures that stay on the old
      * runtime, and give the same output on both runtimes. Run by
      * NativeFileDBTest.fileStatementsInProceduresLeftToTheOldRuntime
      * on table NATF457 (records ABA 1 ABA1, ABC 1 ABC1, ABC 12 ABC12,
      * XYZ 1 XYZ1, keyed by KY1TST, KY2TST), which expects the calls
      * of the two cases on the old runtime.
      * RPG notes: see NATIVE457 and NATIVE463 (F = file declaration,
      * KLIST/KFLD = a key made of the fields named, columns 71-76 =
      * the indicators the operation sets, PR/PI = prototype and
      * interface of a procedure, P ... B / P ... E = the procedure,
      * S in a procedure = a local variable, DSPLY = the output the test
      * asserts on, SETON LR = end of program).
     FNATF457   IF   E           K DISK
     D MSG             S             60
     D PLOC            PR            10
     D POUT            PR             1
     D PIN             PR             1
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
      * 1. PLOC has a local DESTST: its CHAIN fills that local, not the
      * DESTST of the program (data is found by name in the procedure
      * first). PLOC stays on the old runtime. Expected:
      * "1 ABC1 PROGRAM" (the result of PLOC, the DESTST of the program)
     C                   EVAL      DESTST = 'PROGRAM'
     C                   EVAL      MSG = PLOC()
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   DSPLY                   MSG
      * 2. POUT calls PIN, whose CHAIN is not found and sets *IN50 on.
      * On the old runtime too, as PLOC declares DESTST, a field of the
      * record of that CHAIN (a procedure may be called by another one,
      * whose locals the old runtime finds first by name: no procedure
      * may declare the name of data a file statement of a procedure
      * reaches).
      * Expected: "0 1" (the result of POUT, %FOUND, then *IN50)
     C                   SETOFF                                       50
     C                   EVAL      MSG = POUT()
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(*IN50)
     C                   DSPLY                   MSG
     C                   SETON                                        LR
      * PLOC: CHAIN on ABC 1 with the KLIST of the program, into its
      * own DESTST; returns %FOUND and that DESTST
     PPLOC             B
     D PLOC            PI            10
     D DESTST          S             40
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = 1
     C     KEY           CHAIN     NATF457
     C                   RETURN    %CHAR(%FOUND) + ' ' + %TRIM(DESTST)
     PPLOC             E
      * POUT: the result of PIN
     PPOUT             B
     D POUT            PI             1
     C                   RETURN    PIN()
     PPOUT             E
      * PIN: CHAIN on the key NONE 1, not found (indicator 50 on);
      * returns %FOUND
     PPIN              B
     D PIN             PI             1
     C                   EVAL      KY1TST = 'NONE'
     C     KEY           CHAIN     NATF457                            50
     C                   RETURN    %CHAR(%FOUND)
     PPIN              E
