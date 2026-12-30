      * ===========================================================
      * A character field holding *LOVAL (x'00', jariko issue 959) is
      * written to a database file and read back as it is, as on
      * IBM i (docs/ibmi-proof/RPGPROOF26 of smeuperp). Run by
      * StoreTest.testWriteLowValue.
      *
      * RPG notes: fixed format; F = file, D = declarations, C = code;
      * KLIST/KFLD = search key; SETLL/READE = position/read by key;
      * the MU* line is an assertion of the test (here: the field read
      * back is equal to the field LOW, which holds *LOVAL).
      * ===========================================================
     FEMPLOYEE  IF   E           K DISK
     D LOW             S             12    INZ(*LOVAL)
     D KEY             S              6
      * Writing a record whose FIRSTNME is *LOVAL
     C                   EVAL      EMPNO='000010'
     C                   EVAL      FIRSTNME=*LOVAL
     C                   EVAL      MIDINIT='1'
     C                   EVAL      LASTNAME='ROSS'
     C                   EVAL      WORKDEPT='012'
     C                   WRITE     EMPLOYEE
      * Reading it back: FIRSTNME is still *LOVAL
     C                   EVAL      KEY = '000010'
     C     KL            KLIST
     C                   KFLD                    KEY
     C     KL            SETLL      EMPLOYEE
     C     KL            READE      EMPLOYEE
    MU* VAL1(LOW) VAL2(FIRSTNME) COMP(EQ)
     C                   SETON                                        LR
