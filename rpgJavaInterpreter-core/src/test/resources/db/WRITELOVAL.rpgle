      * ===========================================================
      * A character field holding *LOVAL (x'00', jariko issue 959) is
      * written to a database file as blanks: a database cannot store
      * x'00' in a text (PostgreSQL rejects it). Run by
      * StoreTest.testWriteLowValue. This is the behaviour kept from
      * before the fix, not a result of the IBM i.
      *
      * RPG notes: fixed format; F = file, D = declarations, C = code;
      * KLIST/KFLD = search key; SETLL/READE = position/read by key;
      * the MU* line is an assertion of the test (here: the field read
      * back is equal to the blank field BLANK).
      * ===========================================================
     FEMPLOYEE  IF   E           K DISK
     D BLANK           S             12
     D KEY             S              6
      * Writing a record whose FIRSTNME is *LOVAL
     C                   EVAL      EMPNO='000010'
     C                   EVAL      FIRSTNME=*LOVAL
     C                   EVAL      MIDINIT='1'
     C                   EVAL      LASTNAME='ROSS'
     C                   EVAL      WORKDEPT='012'
     C                   WRITE     EMPLOYEE
      * Reading it back: FIRSTNME is blank
     C                   EVAL      KEY = '000010'
     C     KL            KLIST
     C                   KFLD                    KEY
     C     KL            SETLL      EMPLOYEE
     C     KL            READE      EMPLOYEE
    MU* VAL1(BLANK) VAL2(FIRSTNME) COMP(EQ)
     C                   SETON                                        LR
