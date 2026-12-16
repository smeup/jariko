     H DFTACTGRP(*NO)
      * DESCKEYS1 - keys declared DESCEND in the DDS
      * (KA DESCEND, KC ascending). Same data and operations as
      * docs/ibmi-proof/RPGPROOF17 in smeuperp: the expected
      * output is its IBM i output. Left out: CHAIN on a partial
      * key and READP right after READ (see DescendingKeysDBTest).
     FP17L1     IF   E           K DISK
     D MSG             S            120
     D LINE            S            120
     D SA              S              5S 0
     D SC              S              3S 0
     D N               S              3  0
     D OK              S              1
     C     KP            KLIST
     C                   KFLD                    SA
     C     KF            KLIST
     C                   KFLD                    SA
     C                   KFLD                    SC
     C                   EVAL      LINE='T01 READ'
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T02 SETGT HIVAL READP'
     C     *HIVAL        SETGT     P17L1
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C                   READP     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T04 SETLL 200/10 READx3'
     C                   EVAL      SA=200
     C                   EVAL      SC=10
     C     KF            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T05 SETLL 250/0 READx2'
     C                   EVAL      SA=250
     C                   EVAL      SC=0
     C     KF            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T06 SETLL 200 READx3'
     C                   EVAL      SA=200
     C     KP            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T07 SETGT 200 READx2'
     C                   EVAL      SA=200
     C     KP            SETGT     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T08 SETGT 200/10 READx2'
     C                   EVAL      SA=200
     C                   EVAL      SC=10
     C     KF            SETGT     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T09 SETLL 200 READPx2'
     C                   EVAL      SA=200
     C     KP            SETLL     P17L1
     C                   READP     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READP     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T10 SETGT 200 READPE 200'
     C                   EVAL      SA=200
     C     KP            SETGT     P17L1
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C     KP            READPE    P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T11 SETLL 200 READE 200'
     C                   EVAL      SA=200
     C     KP            SETLL     P17L1
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C     KP            READE     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T12 CHAIN 250,200/30,200/10'
     C                   EVAL      SA=250
     C     KP            CHAIN     P17L1
     C                   EVAL      OK=%CHAR(%FOUND)
     C                   EXSR      ADD
     C                   EVAL      SA=200
     C                   EVAL      SC=30
     C     KF            CHAIN     P17L1
     C                   EVAL      OK=%CHAR(%FOUND)
     C                   EXSR      ADD
     C                   EVAL      SA=200
     C                   EVAL      SC=10
     C     KF            CHAIN     P17L1
     C                   EVAL      OK=%CHAR(%FOUND)
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T13 SETLL 250|999|50 READ'
     C                   EVAL      SA=250
     C     KP            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      SA=999
     C     KP            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      SA=50
     C     KP            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T14 SETLL 250 READP'
     C                   EVAL      SA=250
     C     KP            SETLL     P17L1
     C                   READP     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T15 SETGT 200/30 READPx2'
     C                   EVAL      SA=200
     C                   EVAL      SC=30
     C     KF            SETGT     P17L1
     C                   READP     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READP     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T16 SETLL 200/20 READx2'
     C                   EVAL      SA=200
     C                   EVAL      SC=20
     C     KF            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T18 SETLL 200/10 READE 200/10'
     C                   EVAL      SA=200
     C                   EVAL      SC=10
     C     KF            SETLL     P17L1
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C     KF            READE     P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   IF        OK='0'
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T19 SETGT 250 READx2'
     C                   EVAL      SA=250
     C     KP            SETGT     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      LINE='T20 SETLL 300/15 READ'
     C                   EVAL      SA=300
     C                   EVAL      SC=15
     C     KF            SETLL     P17L1
     C                   READ      P17L1
     C                   EVAL      OK=%CHAR(NOT %EOF(P17L1))
     C                   EXSR      ADD
     C                   EVAL      MSG=LINE
     C     MSG           DSPLY
     C                   EVAL      *INLR=*ON
     C                   RETURN
     C     ADD           BEGSR
     C                   IF        OK='1'
     C                   EVAL      LINE=%TRIM(LINE)+' '+%CHAR(KA)
     C                   EVAL      LINE=%TRIM(LINE)+'/'+%CHAR(KC)+'/'+VV
     C                   ELSE
     C                   EVAL      LINE=%TRIM(LINE)+' EOF'
     C                   ENDIF
     C                   ENDSR
