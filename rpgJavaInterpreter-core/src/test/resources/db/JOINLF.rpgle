     H DFTACTGRP(*NO)
      * JOINLF - join logical file ORDERS: P23HDR inner (or left outer)
      * join P23DET on HID = DOID, key HID. The reads of
      * docs/ibmi-proof/RPGPROOF23 (smeuperp) on P23J1/P23J2, without
      * the data load (see JoinLogicalFileDBTest).
     FORDERS    IF   E           K DISK    INFDS(DS1)
     D DS1             DS
     D  R1                   397    400I 0
     D MSG             S            200
     D KH              S              5S 0
     D RR              S             10I 0
     D N               S              3  0
     C                   EVAL      MSG='T01 READ'
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C                   READ      ORDERS
     C                   IF        %EOF(ORDERS)
     C                   EVAL      MSG=%TRIM(MSG)+' EOF'
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      RR=R1
     C                   EXSR      ADD
     C                   ENDDO
     C     MSG           DSPLY
     C                   EVAL      MSG='T02 CHAIN 1 2 3'
     C                   EVAL      KH=1
     C                   DOW       KH <= 3
     C     KH            CHAIN     ORDERS
     C                   IF        %FOUND
     C                   EVAL      RR=R1
     C                   EXSR      ADD
     C                   ELSE
     C                   EVAL      MSG=%TRIM(MSG)+' NF'
     C                   ENDIF
     C                   EVAL      KH=KH+1
     C                   ENDDO
     C     MSG           DSPLY
     C                   EVAL      MSG='T03 SETLL 1 READE 1'
     C                   EVAL      KH=1
     C     KH            SETLL     ORDERS
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C     KH            READE     ORDERS
     C                   IF        %EOF(ORDERS)
     C                   EVAL      MSG=%TRIM(MSG)+' EOF'
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      RR=R1
     C                   EXSR      ADD
     C                   ENDDO
     C     MSG           DSPLY
     C                   EVAL      MSG='T04 SETGT HIVAL READP'
     C     *HIVAL        SETGT     ORDERS
     C                   EVAL      N=0
     C                   DOW       N < 10
     C                   EVAL      N=N+1
     C                   READP     ORDERS
     C                   IF        %EOF(ORDERS)
     C                   EVAL      MSG=%TRIM(MSG)+' EOF'
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      RR=R1
     C                   EXSR      ADD
     C                   ENDDO
     C     MSG           DSPLY
     C                   SETON                                        LR
      *
     C     ADD           BEGSR
     C                   EVAL      MSG=%TRIM(MSG)+' '+%CHAR(HID)+'/'
     C                   EVAL      MSG=%TRIM(MSG)+%CHAR(DLINE)+'/'
     C                   EVAL      MSG=%TRIM(MSG)+%TRIM(DITEM)+'/'
     C                   EVAL      MSG=%TRIM(MSG)+%TRIM(HCUST)+'/'
     C                   EVAL      MSG=%TRIM(MSG)+%CHAR(RR)
     C                   ENDSR
