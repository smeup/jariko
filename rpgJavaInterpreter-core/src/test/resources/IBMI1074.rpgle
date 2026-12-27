     D AC              S              3    DIM(5)
     D AZ              S              5S 0 DIM(5)
     D AP              S              5P 2 DIM(5)
     D AI              S             10I 0 DIM(5)
     D AU              S              5U 0 DIM(5)
     D AV              S             10    DIM(5) VARYING
     D AN              S              1N   DIM(5)
     D AB              S              4B 0 DIM(5)
     D                 DS                  
     D QRY                           10    DIM(5)
     D  QCD                           3    OVERLAY(QRY:1)
     D  QNR                           3S 0 OVERLAY(QRY:*NEXT)
     D DQ              DS                  QUALIFIED
     D  ARR                           4    DIM(3)
     D XAC             S                   LIKE(AC)
     D XAZ             S                   LIKE(AZ)
     D XAP             S                   LIKE(AP)
     D XAI             S                   LIKE(AI)
     D XAU             S                   LIKE(AU)
     D XAV             S                   LIKE(AV)
     D XAN             S                   LIKE(AN)
     D XAB             S                   LIKE(AB)
     D XQCD            S                   LIKE(QCD)
     D XQNR            S                   LIKE(QNR)
     D XDQ             S                   LIKE(DQ.ARR)
     D YAC             S                   LIKE(AC) DIM(2)
     D ZAC             S                   LIKE(XAC)
     D DS2             DS                  
     D  SAC                                LIKE(AC)
     D  STAIL                         2    
     D I               S             10I 0 
     D MSG             S             50    
     D PRC             PR                  
     D  PP                                 LIKE(AC)
     C     *LIKE         DEFINE    AC            DAC
     C     *LIKE         DEFINE    AP            DAP
     C                   EVAL      AC(2)='BB'
     C                   EVAL      XAC='BB'
     C                   EVAL      I=%LOOKUP(XAC:AC)
     C                   EVAL      MSG='01 AC LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='02 AC VAL ['+XAC+']'
     C     MSG           DSPLY
     C                   EVAL      I=%SIZE(XAC)
     C                   EVAL      MSG='03 AC SIZE ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      AZ(3)=7
     C                   EVAL      XAZ=7
     C                   EVAL      I=%LOOKUP(XAZ:AZ)
     C                   EVAL      MSG='04 AZ LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='05 AZ VAL ['+%CHAR(XAZ)+']'
     C     MSG           DSPLY
     C                   EVAL      AP(3)=7.25
     C                   EVAL      XAP=7.25
     C                   EVAL      I=%LOOKUP(XAP:AP)
     C                   EVAL      MSG='06 AP LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='07 AP VAL ['+%CHAR(XAP)+']'
     C     MSG           DSPLY
     C                   EVAL      AI(3)=-7
     C                   EVAL      XAI=-7
     C                   EVAL      I=%LOOKUP(XAI:AI)
     C                   EVAL      MSG='08 AI LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='09 AI VAL ['+%CHAR(XAI)+']'
     C     MSG           DSPLY
     C                   EVAL      AU(3)=7
     C                   EVAL      XAU=7
     C                   EVAL      I=%LOOKUP(XAU:AU)
     C                   EVAL      MSG='10 AU LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='11 AU VAL ['+%CHAR(XAU)+']'
     C     MSG           DSPLY
     C                   EVAL      AB(3)=7
     C                   EVAL      XAB=7
     C                   EVAL      I=%LOOKUP(XAB:AB)
     C                   EVAL      MSG='12 AB LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='13 AB VAL ['+%CHAR(XAB)+']'
     C     MSG           DSPLY
     C                   EVAL      AV(4)='VAR'
     C                   EVAL      XAV='VAR'
     C                   EVAL      I=%LOOKUP(XAV:AV)
     C                   EVAL      MSG='14 AV LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='15 AV VAL ['+XAV+']'
     C     MSG           DSPLY
     C                   EVAL      I=%LEN(XAV)
     C                   EVAL      MSG='16 AV LEN ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      XAN=*ON
     C                   EVAL      MSG='17 AN VAL ['+XAN+']'
     C     MSG           DSPLY
     C                   EVAL      QRY(1)='L/*007zzzz'
     C                   EVAL      XQCD='L/*'
     C                   EVAL      I=%LOOKUP(XQCD:QCD:1:1)
     C                   EVAL      MSG='18 QCD LOOKUP ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='19 QCD VAL ['+XQCD+']'
     C     MSG           DSPLY
     C                   EVAL      XQNR=QNR(1)
     C                   EVAL      MSG='20 QNR VAL ['+%CHAR(XQNR)+']'
     C     MSG           DSPLY
     C                   EVAL      XDQ='WXYZ'
     C                   EVAL      MSG='21 DQ VAL ['+XDQ+']'
     C     MSG           DSPLY
     C                   EVAL      I=%SIZE(XDQ)
     C                   EVAL      MSG='22 DQ SIZE ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      YAC(1)='a'
     C                   EVAL      YAC(2)='b'
     C                   EVAL      MSG='25 DIM VAL ['+YAC(1)+YAC(2)+']'
     C     MSG           DSPLY
     C                   EVAL      I=%ELEM(YAC)
     C                   EVAL      MSG='26 DIM ELEM ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      ZAC='zz'
     C                   EVAL      MSG='27 LIKE LIKE ['+ZAC+']'
     C     MSG           DSPLY
     C                   EVAL      SAC='sub'
     C                   EVAL      STAIL='tt'
     C                   EVAL      MSG='28 SUBFIELD ['+DS2+']'
     C     MSG           DSPLY
     C                   EVAL      I=%SIZE(DS2)
     C                   EVAL      MSG='29 DS SIZE ['+%CHAR(I)+']'
     C     MSG           DSPLY
     C                   EVAL      DAC='def'
     C                   EVAL      MSG='30 DEFINE C ['+DAC+']'
     C     MSG           DSPLY
     C                   EVAL      DAP=1.5
     C                   EVAL      MSG='31 DEFINE P ['+%CHAR(DAP)+']'
     C     MSG           DSPLY
     C                   EVAL      XAC='pro'
     C                   CALLP     PRC(XAC)
     C                   EVAL      MSG='32 AFTER PRC ['+XAC+']'
     C     MSG           DSPLY
     C                   SETON                                        LR
     P PRC             B
     D PRC             PI                  
     D  PP                                 LIKE(AC)
     D LAR             S              4    DIM(3)
     D LX              S                   LIKE(LAR)
     D LG              S                   LIKE(AC)
     C                   EVAL      LX='locx'
     C                   EVAL      MSG='33 LOCAL ['+LX+']'
     C     MSG           DSPLY
     C                   EVAL      LG=PP
     C                   EVAL      MSG='34 LOCAL GLOB ['+LG+']'
     C     MSG           DSPLY
     C                   EVAL      MSG='35 PARM ['+PP+']'
     C     MSG           DSPLY
     C                   EVAL      PP='chg'
     P                 E
