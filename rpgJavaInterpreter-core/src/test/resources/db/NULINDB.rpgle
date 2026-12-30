     H DFTACTGRP(*NO)
      * ===========================================================
      * x'00' in the character fields and in the keys of a file.
      * The operations are those of docs/ibmi-proof/RPGPROOF26
      * (smeuperp), run on IBM i V7R5; run by NulInDatabaseTest.
      *
      * T1-T4: a data structure of numbers is moved in the text field
      *   TX, written, read back and used. A packed number keeps two
      *   digits in each byte, so it is full of x'00' bytes: if one of
      *   them changes, the number read back is another one.
      * T5-T18: *LOVAL (x'00') and blank (x'40') are two different
      *   keys. The file holds LOW (x'000000'), BLK (blank), AA0
      *   ('AA' + x'00'), AAB ('AA '), AAA ('AAA').
      *
      * RPG notes: F = file, D = declarations, C = code. MOVEL(P)
      * copies from the left and pads with blanks; CHAIN = read the
      * record with that key; SETLL/SETGT = position at the first
      * record not below / above the key; READ/READP = next/prior
      * record; READE = next record if it has that key.
      * ===========================================================
     FP26FILE   UF A E           K DISK    USROPN
     D MSG             S            200
     D LBL             S             60
     D YN              S              3
     D AMT             DS
     D  AM                           20P 6 DIM(3)
     D SUM             DS
     D  SM                           20P 6 DIM(3) INZ
     D MIX             DS
     D  XZ                            7S 2
     D  XP                            7P 2
     D  XI                           10I 0
     D  XU                            5U 0
     D  XB                            9B 0
     D  XJ                            5I 0
     D MIXSAV          S             23
     D SAVE            S            120
     D KLOW            S              3
     C                   OPEN      P26FILE
      * ---- T1/T2 packed amounts written and read
     C                   EVAL      AM(1)=1020304.5
     C                   EVAL      AM(2)=-250.000001
     C                   EVAL      AM(3)=0
     C                   MOVEL(P)  AMT           TX
     C                   EVAL      K1='ZZ1'
     C                   EVAL      VV='P'
     C                   EVAL      SAVE=TX
     C                   WRITE     P26REC
     C                   CLEAR                   TX
     C                   CLEAR                   AMT
     C     'ZZ1'         CHAIN     P26FILE
     C                   EVAL      LBL='T1 text unchanged, WRITE+CHAIN'
     C                   EVAL      YN='NO'
     C                   IF        TX=SAVE
     C                   EVAL      YN='YES'
     C                   ENDIF
     C                   EVAL      MSG=%TRIM(LBL)+': '+YN
     C     MSG           DSPLY
     C                   MOVEL(P)  TX            AMT
     C                   ADD       AM(1)         SM(1)
     C                   ADD       AM(2)         SM(2)
     C                   ADD       AM(3)         SM(3)
     C                   EVAL      MSG='sums '+%CHAR(SM(1))+' '+%CHAR(SM(2))
     C                   EVAL      MSG=%TRIM(MSG)+' '+%CHAR(SM(3))
     C     MSG           DSPLY
     C                   EVAL      LBL='T2 sums of amounts read back'
     C                   EVAL      YN='NO'
     C                   IF        SM(1)=1020304.5 AND SM(2)=-250.000001
     C                   EVAL      YN='YES'
     C                   ENDIF
     C                   EVAL      MSG=%TRIM(LBL)+': '+YN
     C     MSG           DSPLY
      * ---- T3 update
     C                   EVAL      AM(1)=-7
     C                   EVAL      AM(2)=100000
     C                   MOVEL(P)  AMT           TX
     C                   EVAL      SAVE=TX
     C                   UPDATE    P26REC
     C                   CLEAR                   TX
     C     'ZZ1'         CHAIN     P26FILE
     C                   EVAL      LBL='T3 text unchanged, UPDATE+CHAIN'
     C                   EVAL      YN='NO'
     C                   IF        TX=SAVE
     C                   EVAL      YN='YES'
     C                   ENDIF
     C                   EVAL      MSG=%TRIM(LBL)+': '+YN
     C     MSG           DSPLY
      * ---- T4 the other types
     C                   EVAL      XZ=-12.5
     C                   EVAL      XP=100
     C                   EVAL      XI=-2
     C                   EVAL      XU=256
     C                   EVAL      XB=65536
     C                   EVAL      XJ=1
     C                   MOVEL(P)  MIX           TX
     C                   EVAL      MIXSAV=MIX
     C                   EVAL      SAVE=TX
     C                   EVAL      K1='ZZ2'
     C                   WRITE     P26REC
     C                   CLEAR                   TX
     C                   CLEAR                   MIX
     C     'ZZ2'         CHAIN     P26FILE
     C                   MOVEL(P)  TX            MIX
     C                   EVAL      LBL='T4 zoned packed int uns bin unchanged'
     C                   EVAL      YN='NO'
     C                   IF        %SUBST(MIX:1:23)=MIXSAV AND TX=SAVE
     C                   EVAL      YN='YES'
     C                   ENDIF
     C                   EVAL      MSG=%TRIM(LBL)+': '+YN
     C     MSG           DSPLY
     C                   EVAL      MSG='mixed '+%CHAR(XZ)+' '+%CHAR(XP)
     C                   EVAL      MSG=%TRIM(MSG)+' '+%CHAR(XI)
     C                   EVAL      MSG=%TRIM(MSG)+' '+%CHAR(XU)+' '+%CHAR(XB)
     C                   EVAL      MSG=%TRIM(MSG)+' '+%CHAR(XJ)
     C     MSG           DSPLY
      * ---- keys
      * (CLRPFM on IBM i: here the two records are deleted)
     C     'ZZ1'         CHAIN     P26FILE
     C                   DELETE    P26REC
     C     'ZZ2'         CHAIN     P26FILE
     C                   DELETE    P26REC
     C                   CLEAR                   TX
     C                   EVAL      K1='AAA'
     C                   EVAL      VV='AAA'
     C                   WRITE     P26REC
     C                   EVAL      K1=*BLANKS
     C                   EVAL      VV='BLK'
     C                   WRITE     P26REC
     C                   EVAL      KLOW=*LOVAL
     C                   EVAL      K1='AA'+%SUBST(KLOW:1:1)
     C                   EVAL      VV='AA0'
     C                   WRITE     P26REC
     C                   EVAL      K1=*LOVAL
     C                   EVAL      VV='LOW'
     C                   WRITE     P26REC
     C                   EVAL      K1='AA '
     C                   EVAL      VV='AAB'
     C                   WRITE     P26REC
     C                   MOVEL(P)  *LOVAL        KLOW
      * order of the file
     C     *LOVAL        SETLL     P26FILE
     C                   EVAL      LBL='T5 order'
     C                   DO        6
     C                   EVAL      VV='???'
     C                   READ      P26FILE
     C                   EXSR      SHOWK
     C                   ENDDO
     C                   EVAL      VV='???'
     C     *LOVAL        SETLL     P26FILE
     C                   READ      P26FILE
     C                   EVAL      LBL='T6 *LOVAL SETLL READ'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     *LOVAL        SETGT     P26FILE
     C                   READ      P26FILE
     C                   EVAL      LBL='T7 *LOVAL SETGT READ'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     KLOW          SETLL     P26FILE
     C                   READ      P26FILE
     C                   EVAL      LBL='T8 field low SETLL READ'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     KLOW          SETGT     P26FILE
     C                   READ      P26FILE
     C                   EVAL      LBL='T9 field low SETGT READ'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     KLOW          SETLL     P26FILE
     C     KLOW          READE     P26FILE
     C                   EVAL      LBL='T10 field low SETLL READE'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     KLOW          SETGT     P26FILE
     C                   READP     P26FILE
     C                   EVAL      LBL='T11 field low SETGT READP'
     C                   EXSR      SHOWK
     C                   EVAL      KLOW=*BLANKS
     C                   EVAL      VV='???'
     C     KLOW          SETLL     P26FILE
     C                   READ      P26FILE
     C                   EVAL      LBL='T12 blank SETLL READ'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     KLOW          SETGT     P26FILE
     C                   READ      P26FILE
     C                   EVAL      LBL='T13 blank SETGT READ'
     C                   EXSR      SHOWK
     C                   EVAL      VV='???'
     C     KLOW          SETLL     P26FILE
     C                   READP     P26FILE
     C                   EVAL      LBL='T14 blank SETLL READP'
     C                   EXSR      SHOWK
     C                   EVAL      KLOW=*LOVAL
     C                   EVAL      VV='???'
     C     KLOW          CHAIN     P26FILE
     C                   EVAL      LBL='T15 CHAIN low'
     C                   EXSR      SHOWK
     C                   EVAL      KLOW=*BLANKS
     C                   EVAL      VV='???'
     C     KLOW          CHAIN     P26FILE
     C                   EVAL      LBL='T16 CHAIN blank'
     C                   EXSR      SHOWK
     C                   EVAL      KLOW=*LOVAL
     C                   EVAL      KLOW='AA'+%SUBST(KLOW:1:1)
     C                   EVAL      VV='???'
     C     KLOW          CHAIN     P26FILE
     C                   EVAL      LBL='T17 CHAIN C1C100'
     C                   EXSR      SHOWK
     C                   EVAL      KLOW='AA '
     C                   EVAL      VV='???'
     C     KLOW          CHAIN     P26FILE
     C                   EVAL      LBL='T18 CHAIN C1C140'
     C                   EXSR      SHOWK
     C                   CLOSE     P26FILE
     C                   SETON                                        LR
     C     SHOWK         BEGSR
     C                   EVAL      MSG=%TRIM(LBL)+': '+VV
     C                   IF        VV='???'
     C                   EVAL      MSG=%TRIM(LBL)+': none'
     C                   ENDIF
     C     MSG           DSPLY
     C                   ENDSR
