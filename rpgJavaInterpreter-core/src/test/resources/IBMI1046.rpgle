      * IBMI1046 - where OVERLAY(name:*NEXT) puts a data structure subfield
      * (jariko #1046). Run by Ibmi1046Test, expected lines taken from IBM i.
      * Fixed format: D lines declare data (DS = data structure, the indented
      * names are its subfields), C lines are code. DSPLY prints the line the
      * test checks, SETON LR ends the program. OVERLAY(X:n) places a subfield
      * at byte n of X; OVERLAY(X:*NEXT) after the furthest byte already used.
      * A position is probed by filling an area with dots, writing one subfield
      * and printing where the first byte which is not a dot is (%CHECK).
      * A: the layout of the issue. G: numeric types, they start as zero.
      * B to H: overlays in various orders, on a subfield (S.) and on the data
      * structure name (T.).
      * A: FILEK, FILEP at 55, 56; INIIDX, FINIDX at 57, 59
     D                 DS                  INZ
     DSVIDX                          60    DIM(100)
     D FILEX                         54    OVERLAY(SVIDX:1)
     D FILES                         52    OVERLAY(SVIDX:1)
     D FILEK                          1    OVERLAY(SVIDX:*NEXT)
     D FILEP                          1    OVERLAY(SVIDX:*NEXT)
     D INIIDX                         5I 0 OVERLAY(SVIDX:*NEXT)
     D FINIDX                         5I 0 OVERLAY(SVIDX:*NEXT)
      * G: TYU, TYBI, TYS, TYP, TYC at 11, 13, 15, 18, 20
     D                 DS                  INZ
     DTY                             30    DIM(3)
     D TYA                           10    OVERLAY(TY:1)
     D TYB                            4    OVERLAY(TY:1)
     D TYU                            5U 0 OVERLAY(TY:*NEXT)
     D TYBI                           4B 0 OVERLAY(TY:*NEXT)
     D TYS                            3S 0 OVERLAY(TY:*NEXT)
     D TYP                            3P 0 OVERLAY(TY:*NEXT)
     D TYC                            2    OVERLAY(TY:*NEXT)
     D                 DS
      * B to H on a subfield: *NEXT expected at 7, 7, 8, 7, 9
     DSB                             20
     D SB1                            6    OVERLAY(SB:1)
     D SB2                            4    OVERLAY(SB:1)
     D SBN                            1    OVERLAY(SB:*NEXT)
     D                 DS
     DSC                             20
     D SC1                            2    OVERLAY(SC:5)
     D SCN                            1    OVERLAY(SC:*NEXT)
     D                 DS
     DSD                             20
     D SD1                            3    OVERLAY(SD:5)
     D SD2                            2    OVERLAY(SD:1)
     D SDN                            1    OVERLAY(SD:*NEXT)
     D                 DS
     DSF                             20
     D SF1                            2    OVERLAY(SF:1) DIM(3)
     D SFN                            1    OVERLAY(SF:*NEXT)
     D                 DS
     DSH                             20
     D SH1                            4    OVERLAY(SH:1)
     D SH2                            2    OVERLAY(SH:*NEXT)
     D SH3                            8    OVERLAY(SH:1)
     D SHN                            1    OVERLAY(SH:*NEXT)
      * B to H on the data structure name: 7, 7, 8, 7, 9
     DTB               DS
     D TB1                            6    OVERLAY(TB:1)
     D TB2                            4    OVERLAY(TB:1)
     D TBN                            1    OVERLAY(TB:*NEXT)
     D TBALL                   1     20
     DTC               DS
     D TC1                            2    OVERLAY(TC:5)
     D TCN                            1    OVERLAY(TC:*NEXT)
     D TCALL                   1     20
     DTD               DS
     D TD1                            3    OVERLAY(TD:5)
     D TD2                            2    OVERLAY(TD:1)
     D TDN                            1    OVERLAY(TD:*NEXT)
     D TDALL                   1     20
     DTF               DS
     D TF1                            2    OVERLAY(TF:1) DIM(3)
     D TFN                            1    OVERLAY(TF:*NEXT)
     D TFALL                   1     20
     DTH               DS
     D TH1                            4    OVERLAY(TH:1)
     D TH2                            2    OVERLAY(TH:*NEXT)
     D TH3                            8    OVERLAY(TH:1)
     D THN                            1    OVERLAY(TH:*NEXT)
     D THALL                   1     20
     DMSG              S             52
     DW                S             60
     DI                S              3S 0
      * A: initial values (all 0), positions, and values written back
     C                   EVAL      MSG='A INIIDX1=' + %CHAR(INIIDX(1))
     C     MSG           DSPLY
     C                   EVAL      MSG='A INIIDX100=' + %CHAR(INIIDX(100))
     C     MSG           DSPLY
     C                   EVAL      MSG='A FINIDX1=' + %CHAR(FINIDX(1))
     C     MSG           DSPLY
     C                   EVAL      MSG='A FINIDX100=' + %CHAR(FINIDX(100))
     C     MSG           DSPLY
     C                   EVAL      SVIDX(2)=*ALL'.'
     C                   EVAL      FILEK(2)='X'
     C                   EVAL      W=SVIDX(2)
     C                   EVAL      MSG='A pos FILEK=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SVIDX(2)=*ALL'.'
     C                   EVAL      FILEP(2)='X'
     C                   EVAL      W=SVIDX(2)
     C                   EVAL      MSG='A pos FILEP=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SVIDX(2)=*ALL'.'
     C                   EVAL      INIIDX(2)=1
     C                   EVAL      W=SVIDX(2)
     C                   EVAL      MSG='A pos INIIDX=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SVIDX(2)=*ALL'.'
     C                   EVAL      FINIDX(2)=1
     C                   EVAL      W=SVIDX(2)
     C                   EVAL      MSG='A pos FINIDX=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SVIDX(100)=*ALL'.'
     C                   EVAL      FINIDX(100)=1
     C                   EVAL      W=SVIDX(100)
     C                   EVAL      MSG='A pos FINIDX100=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      INIIDX(3)=-7
     C                   EVAL      FINIDX(3)=300
     C                   EVAL      MSG='A INIIDX3=' + %CHAR(INIIDX(3))
     C     MSG           DSPLY
     C                   EVAL      MSG='A FINIDX3=' + %CHAR(FINIDX(3))
     C     MSG           DSPLY
     C                   EVAL      MSG='A INIIDX4=' + %CHAR(INIIDX(4))
     C     MSG           DSPLY
      * G: initial values and positions of each type
     C                   EVAL      MSG='G TYU1=' + %CHAR(TYU(1))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYU3=' + %CHAR(TYU(3))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYBI1=' + %CHAR(TYBI(1))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYBI3=' + %CHAR(TYBI(3))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYS1=' + %CHAR(TYS(1))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYS3=' + %CHAR(TYS(3))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYP1=' + %CHAR(TYP(1))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYP3=' + %CHAR(TYP(3))
     C     MSG           DSPLY
     C                   EVAL      MSG='G TYC1=' + '[' + TYC(1) + ']'
     C     MSG           DSPLY
     C                   EVAL      TY(2)=*ALL'.'
     C                   EVAL      TYU(2)=1
     C                   EVAL      W=TY(2)
     C                   EVAL      MSG='G pos TYU=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TY(2)=*ALL'.'
     C                   EVAL      TYBI(2)=1
     C                   EVAL      W=TY(2)
     C                   EVAL      MSG='G pos TYBI=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TY(2)=*ALL'.'
     C                   EVAL      TYS(2)=1
     C                   EVAL      W=TY(2)
     C                   EVAL      MSG='G pos TYS=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TY(2)=*ALL'.'
     C                   EVAL      TYP(2)=1
     C                   EVAL      W=TY(2)
     C                   EVAL      MSG='G pos TYP=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TY(2)=*ALL'.'
     C                   EVAL      TYC(2)='X'
     C                   EVAL      W=TY(2)
     C                   EVAL      MSG='G pos TYC=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
      * B to H: the position of the *NEXT subfield
     C                   EVAL      SB=*ALL'.'
     C                   EVAL      SBN='X'
     C                   EVAL      W=SB
     C                   EVAL      MSG='B sub *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SC=*ALL'.'
     C                   EVAL      SCN='X'
     C                   EVAL      W=SC
     C                   EVAL      MSG='C sub *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SD=*ALL'.'
     C                   EVAL      SDN='X'
     C                   EVAL      W=SD
     C                   EVAL      MSG='D sub *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SF=*ALL'.'
     C                   EVAL      SFN='X'
     C                   EVAL      W=SF
     C                   EVAL      MSG='F sub *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      SH=*ALL'.'
     C                   EVAL      SHN='X'
     C                   EVAL      W=SH
     C                   EVAL      MSG='H sub *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TBALL=*ALL'.'
     C                   EVAL      TBN='X'
     C                   EVAL      W=TBALL
     C                   EVAL      MSG='B ds *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TCALL=*ALL'.'
     C                   EVAL      TCN='X'
     C                   EVAL      W=TCALL
     C                   EVAL      MSG='C ds *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TDALL=*ALL'.'
     C                   EVAL      TDN='X'
     C                   EVAL      W=TDALL
     C                   EVAL      MSG='D ds *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      TFALL=*ALL'.'
     C                   EVAL      TFN='X'
     C                   EVAL      W=TFALL
     C                   EVAL      MSG='F ds *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   EVAL      THALL=*ALL'.'
     C                   EVAL      THN='X'
     C                   EVAL      W=THALL
     C                   EVAL      MSG='H ds *NEXT=' + %CHAR(%CHECK('.':W))
     C     MSG           DSPLY
     C                   SETON                                        LR
