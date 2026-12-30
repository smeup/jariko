     H DFTACTGRP(*NO)
      * ===========================================================
      * x'00' (*LOVAL) in a field and in a key on PostgreSQL, which
      * cannot store it in a text: reload stores a blank in its place.
      * It is a limit of that database, not what the IBM i does (see
      * NULINDB). Run by NulInPostgresTest.
      *
      * RPG notes: F = file, D = declarations, C = code; CHAIN = read
      * the record with that key; SETLL = position at the first record
      * not below the key; READ = next record.
      * ===========================================================
     FP26FILE   UF A E           K DISK
     D MSG             S             50
     D LOW             S              3    INZ(*LOVAL)
      * The key is *LOVAL and the text has a x'00' in the middle
     C                   EVAL      K1=*LOVAL
     C                   EVAL      TX='A'+%SUBST(LOW:1:1)+'B'
     C                   EVAL      VV='LOW'
     C                   WRITE     P26REC
     C                   CLEAR                   P26REC
     C     LOW           CHAIN     P26FILE
     C                   EVAL      MSG='CHAIN low: '+VV+' '+%TRIM(TX)
     C     MSG           DSPLY
      * UPDATE with another x'00'
     C                   EVAL      TX='C'+%SUBST(LOW:1:1)+'D'
     C                   UPDATE    P26REC
     C                   CLEAR                   P26REC
     C     *LOVAL        SETLL     P26FILE
     C                   READ      P26FILE
     C                   EVAL      MSG='SETLL *LOVAL, READ: '+VV+' '+%TRIM(TX)
     C     MSG           DSPLY
     C                   SETON                                        LR
