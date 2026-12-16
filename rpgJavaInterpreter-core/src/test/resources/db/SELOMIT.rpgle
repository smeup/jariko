     H DFTACTGRP(*NO)
      * SELOMIT - logical file with select/omit (implicitWhere).
      * The reads of docs/ibmi-proof/RPGPROOF19-22 in smeuperp
      * (T01-T09 but T03, a CHAIN on a partial key): the expected
      * output is their IBM i output. The rules come from the
      * metadata of P19L4 (see SelectOmitDBTest).
     FP19L4     IF   E           K DISK
     D MSG             S            250
     D LINE            S            250
     D SD              S              3
     D SA              S              5S 0
     D N               S              3  0
     D OK              S              1
     C     KP            KLIST
     C                   KFLD                    SD
     C     KF            KLIST
     C                   KFLD                    SD
     C                   KFLD                    SA
     C                   EVAL      LINE='T01 READ'
     C                   EVAL      N=0
     C                   DOW       N < 12
     C                   EVAL      N=N+1
     C                   READ      P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T02 SETGT HIVAL READP'
     C     *HIVAL        SETGT     P19L4
     C                   EVAL      N=0
     C                   DOW       N < 12
     C                   EVAL      N=N+1
     C                   READP     P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T04 CHAIN K1/1000 K1/1001 K5/5000'
     C                   EVAL      SD='K1'
     C                   EVAL      SA=1000
     C     KF            CHAIN     P19L4
     C                   EVAL      OK=%CHAR(%FOUND)
     C                   EXSR      ADD
     C                   EVAL      SD='K1'
     C                   EVAL      SA=1001
     C     KF            CHAIN     P19L4
     C                   EVAL      OK=%CHAR(%FOUND)
     C                   EXSR      ADD
     C                   EVAL      SD='K5'
     C                   EVAL      SA=5000
     C     KF            CHAIN     P19L4
     C                   EVAL      OK=%CHAR(%FOUND)
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T05 SETLL K2 READx2'
     C                   EVAL      SD='K2'
     C     KP            SETLL     P19L4
     C                   READ      P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   READ      P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T06 SETGT K1 READ SETGT K3 READP'
     C                   EVAL      SD='K1'
     C     KP            SETGT     P19L4
     C                   READ      P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   EVAL      SD='K3'
     C     KP            SETGT     P19L4
     C                   READP     P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T07 SETLL K1 READE K1'
     C                   EVAL      SD='K1'
     C     KP            SETLL     P19L4
     C                   EVAL      N=0
     C                   DOW       N < 12
     C                   EVAL      N=N+1
     C     KP            READE     P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T08 SETGT K1 READPE K1'
     C                   EVAL      SD='K1'
     C     KP            SETGT     P19L4
     C                   EVAL      N=0
     C                   DOW       N < 12
     C                   EVAL      N=N+1
     C     KP            READPE    P19L4
     C                   EVAL      OK=%CHAR(NOT %EOF(P19L4))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T09 SETLL EQ K5 K1/1000 K1 K2/2001'
     C                   EVAL      SD='K5'
     C     KP            SETLL     P19L4
     C                   EVAL      LINE=%TRIM(LINE)+' EQ='+%CHAR(%EQUAL)
     C                   EVAL      SD='K1'
     C                   EVAL      SA=1000
     C     KF            SETLL     P19L4
     C                   EVAL      LINE=%TRIM(LINE)+' EQ='+%CHAR(%EQUAL)
     C                   EVAL      SD='K1'
     C     KP            SETLL     P19L4
     C                   EVAL      LINE=%TRIM(LINE)+' EQ='+%CHAR(%EQUAL)
     C                   EVAL      SD='K2'
     C                   EVAL      SA=2001
     C     KF            SETLL     P19L4
     C                   EVAL      LINE=%TRIM(LINE)+' EQ='+%CHAR(%EQUAL)
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   SETON                                        LR
     C     ADD           BEGSR
     C                   IF        OK='1'
     C                   EVAL      LINE=%TRIM(LINE)+' '+%TRIM(KD)
     C                   EVAL      LINE=%TRIM(LINE)+'/'+%CHAR(KA)+'/'+VV
     C                   ELSE
     C                   EVAL      LINE=%TRIM(LINE)+' EOF'
     C                   ENDIF
     C                   ENDSR
