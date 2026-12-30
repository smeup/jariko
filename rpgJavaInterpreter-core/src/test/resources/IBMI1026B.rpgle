      * jariko #1026: %SUBST on the left of EVAL: array elements,
      * subfields, data structures; figurative constants on the right.
     DS10              S             10
     DV10              S             10    VARYING
     DW10              S             10    VARYING
     DC3               S              3
     DC10              S             10
     DI                S             10I 0
     DL                S             10I 0
     DPS               S              5P 0
     DZL               S              3S 0
     DE                S              3
     DARR              S              4    DIM(3)
     DARV              S              6    DIM(3) VARYING
     DDS1              DS
     D F1                             4
     D F2                             4
     D FA                             3    DIM(3)
     D FV                             6    VARYING
     DQD               DS                  QUALIFIED
     D QF                             4
     D QV                             6    VARYING
     D QT                             3
     D QA                             3    DIM(2)
     DDW               DS
     D W1                             4
     D W2                             4
     DDOC              DS                  OCCURS(2)
     D O1                             4
     D O2                             4
     DIND              S              1N
     DMSG              S             52
      * 01 element: longer
     C                   EVAL      ARR='abcd'
     C                   EVAL      %SUBST(ARR(2):2:1)='XYZ'
     C                   EVAL      MSG='01 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 02 element: variable index, longer
     C                   EVAL      ARR='abcd'
     C                   EVAL      I=3
     C                   EVAL      L=2
     C                   EVAL      %SUBST(ARR(I):L:L)='WXYZ'
     C                   EVAL      MSG='02 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 03 element: shorter
     C                   EVAL      ARR='abcd'
     C                   EVAL      %SUBST(ARR(2):2:3)='X'
     C                   EVAL      MSG='03 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 04 element: no length, longer
     C                   EVAL      ARR='abcd'
     C                   EVAL      %SUBST(ARR(2):3)='WXYZ'
     C                   EVAL      MSG='04 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 05 element: no length, shorter
     C                   EVAL      ARR='abcd'
     C                   EVAL      %SUBST(ARR(2):2)='X'
     C                   EVAL      MSG='05 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 06 varying element: longer
     C                   EVAL      ARV(1)='uno'
     C                   EVAL      ARV(2)='due'
     C                   EVAL      ARV(3)='tre'
     C                   EVAL      %SUBST(ARV(2):1:1)='XYZ'
     C                   EVAL      MSG='06 ['+ARV(1)+'/'+ARV(2)+'/'+ARV(3)+']'
     C     MSG           DSPLY
      * 07 varying element: no length, longer
     C                   EVAL      ARV(1)='uno'
     C                   EVAL      ARV(2)='due'
     C                   EVAL      ARV(3)='tre'
     C                   EVAL      %SUBST(ARV(2):2)='WXYZ'
     C                   EVAL      MSG='07 ['+ARV(1)+'/'+ARV(2)+'/'+ARV(3)+']'
     C     MSG           DSPLY
      * 08 varying element: no length, shorter
     C                   EVAL      ARV(1)='uno'
     C                   EVAL      ARV(2)='due'
     C                   EVAL      ARV(3)='tre'
     C                   EVAL      %SUBST(ARV(2):1)='X'
     C                   EVAL      MSG='08 ['+ARV(1)+'/'+ARV(2)+'/'+ARV(3)+']'
     C     MSG           DSPLY
      * 09 subfield: longer
     C                   EVAL      F1='abcd'
     C                   EVAL      F2='efgh'
     C                   EVAL      %SUBST(F1:2:1)='XYZ'
     C                   EVAL      MSG='09 ['+F1+'/'+F2+']'
     C     MSG           DSPLY
      * 10 subfield: no length, longer
     C                   EVAL      F1='abcd'
     C                   EVAL      F2='efgh'
     C                   EVAL      %SUBST(F1:3)='WXYZ'
     C                   EVAL      MSG='10 ['+F1+'/'+F2+']'
     C     MSG           DSPLY
      * 11 subfield: shorter
     C                   EVAL      F1='abcd'
     C                   EVAL      F2='efgh'
     C                   EVAL      %SUBST(F1:1:3)='X'
     C                   EVAL      MSG='11 ['+F1+'/'+F2+']'
     C     MSG           DSPLY
      * 12 array subfield: longer
     C                   EVAL      FA(1)='abc'
     C                   EVAL      FA(2)='def'
     C                   EVAL      FA(3)='ghi'
     C                   EVAL      %SUBST(FA(2):2:1)='XYZ'
     C                   EVAL      MSG='12 ['+FA(1)+'/'+FA(2)+'/'+FA(3)+']'
     C     MSG           DSPLY
      * 13 varying subfield: longer
     C                   EVAL      FV='HELLO'
     C                   EVAL      %SUBST(FV:2:1)='XYZ'
     C                   EVAL      MSG='13 ['+FV+']'
     C                             +%CHAR(%LEN(FV))
     C     MSG           DSPLY
      * 14 varying subfield: no length, longer
     C                   EVAL      FV='HELLO'
     C                   EVAL      %SUBST(FV:4)='WXYZ'
     C                   EVAL      MSG='14 ['+FV+']'
     C                             +%CHAR(%LEN(FV))
     C     MSG           DSPLY
      * 15 varying subfield: no length, shorter
     C                   EVAL      FV='HELLO'
     C                   EVAL      %SUBST(FV:3)='X'
     C                   EVAL      MSG='15 ['+FV+']'
     C                             +%CHAR(%LEN(FV))
     C     MSG           DSPLY
      * 16 DS.FIELD: longer
     C                   EVAL      QD.QF='abcd'
     C                   EVAL      QD.QV='HELLO'
     C                   EVAL      QD.QT='xyz'
     C                   EVAL      %SUBST(QD.QF:2:1)='123'
     C                   EVAL      MSG='16 ['+QD.QF+'/'+QD.QV+'/'+QD.QT+']'
     C     MSG           DSPLY
      * 17 DS.FIELD: no length, longer
     C                   EVAL      QD.QF='abcd'
     C                   EVAL      QD.QV='HELLO'
     C                   EVAL      QD.QT='xyz'
     C                   EVAL      %SUBST(QD.QF:3)='1234'
     C                   EVAL      MSG='17 ['+QD.QF+'/'+QD.QV+'/'+QD.QT+']'
     C     MSG           DSPLY
      * 18 DS.FIELD varying: longer
     C                   EVAL      QD.QF='abcd'
     C                   EVAL      QD.QV='HELLO'
     C                   EVAL      QD.QT='xyz'
     C                   EVAL      %SUBST(QD.QV:2:1)='123'
     C                   EVAL      MSG='18 ['+QD.QF+'/'+QD.QV+'/'+QD.QT+']'
     C     MSG           DSPLY
      * 19 DS.FIELD varying: no length, shorter
     C                   EVAL      QD.QF='abcd'
     C                   EVAL      QD.QV='HELLO'
     C                   EVAL      QD.QT='xyz'
     C                   EVAL      %SUBST(QD.QV:3)='1'
     C                   EVAL      MSG='19 ['+QD.QF+'/'+QD.QV+'/'+QD.QT+']'
     C     MSG           DSPLY
      * 20 DS.FIELD(index): longer
     C                   EVAL      QD.QA(1)='abc'
     C                   EVAL      QD.QA(2)='def'
     C                   EVAL      %SUBST(QD.QA(2):2:1)='123'
     C                   EVAL      MSG='20 ['+QD.QA(1)+'/'+QD.QA(2)+']'
     C     MSG           DSPLY
      * 21 whole data structure: longer
     C                   EVAL      W1='abcd'
     C                   EVAL      W2='efgh'
     C                   EVAL      %SUBST(DW:4:2)='1234'
     C                   EVAL      MSG='21 ['+W1+'/'+W2+']'
     C     MSG           DSPLY
      * 22 whole data structure: no length, shorter
     C                   EVAL      W1='abcd'
     C                   EVAL      W2='efgh'
     C                   EVAL      %SUBST(DW:4)='1'
     C                   EVAL      MSG='22 ['+W1+'/'+W2+']'
     C     MSG           DSPLY
      * 23 occurrence, whole: longer
     C     2             OCCUR     DOC
     C                   EVAL      O1='abcd'
     C                   EVAL      O2='efgh'
     C                   EVAL      %SUBST(DOC:4:2)='1234'
     C                   EVAL      MSG='23 ['+O1+'/'+O2+']'
     C     MSG           DSPLY
      * 24 occurrence, subfield: longer
     C     2             OCCUR     DOC
     C                   EVAL      O1='abcd'
     C                   EVAL      O2='efgh'
     C                   EVAL      %SUBST(O1:2:1)='1234'
     C                   EVAL      MSG='24 ['+O1+'/'+O2+']'
     C     MSG           DSPLY
      * 25 value from a data structure
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      W1='abcd'
     C                   EVAL      W2='efgh'
     C                   EVAL      %SUBST(S10:2:2)=DW
     C                   EVAL      MSG='25 ['+S10+']'
     C     MSG           DSPLY
      * 26 fixed: *BLANKS
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*BLANKS
     C                   EVAL      MSG='26 ['+S10+']'
     C     MSG           DSPLY
      * 27 fixed: *BLANKS no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)=*BLANKS
     C                   EVAL      MSG='27 ['+S10+']'
     C     MSG           DSPLY
      * 28 fixed: *ZEROS
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*ZEROS
     C                   EVAL      MSG='28 ['+S10+']'
     C     MSG           DSPLY
      * 29 fixed: *ZEROS no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)=*ZEROS
     C                   EVAL      MSG='29 ['+S10+']'
     C     MSG           DSPLY
      * 30 fixed: *ALL'xy'
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*ALL'xy'
     C                   EVAL      MSG='30 ['+S10+']'
     C     MSG           DSPLY
      * 31 fixed: *ALL'xy' no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)=*ALL'xy'
     C                   EVAL      MSG='31 ['+S10+']'
     C     MSG           DSPLY
      * 32 fixed: *ON
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*ON
     C                   EVAL      MSG='32 ['+S10+']'
     C     MSG           DSPLY
      * 33 fixed: *ON no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)=*ON
     C                   EVAL      MSG='33 ['+S10+']'
     C     MSG           DSPLY
      * 34 fixed: *OFF
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=*OFF
     C                   EVAL      MSG='34 ['+S10+']'
     C     MSG           DSPLY
      * 35 fixed: *OFF no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)=*OFF
     C                   EVAL      MSG='35 ['+S10+']'
     C     MSG           DSPLY
      * 36 element: *BLANKS
     C                   EVAL      ARR='abcd'
     C                   EVAL      %SUBST(ARR(2):2:2)=*BLANKS
     C                   EVAL      MSG='36 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 37 element: *ALL
     C                   EVAL      ARR='abcd'
     C                   EVAL      %SUBST(ARR(2):2:3)=*ALL'xy'
     C                   EVAL      MSG='37 ['+ARR(1)+'/'+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 38 subfield: *BLANKS
     C                   EVAL      F1='abcd'
     C                   EVAL      F2='efgh'
     C                   EVAL      %SUBST(F1:2:2)=*BLANKS
     C                   EVAL      MSG='38 ['+F1+'/'+F2+']'
     C     MSG           DSPLY
      * 39 DS.FIELD: *ZEROS
     C                   EVAL      QD.QF='abcd'
     C                   EVAL      QD.QV='HELLO'
     C                   EVAL      QD.QT='xyz'
     C                   EVAL      %SUBST(QD.QF:2:2)=*ZEROS
     C                   EVAL      MSG='39 ['+QD.QF+'/'+QD.QV+'/'+QD.QT+']'
     C     MSG           DSPLY
      * 40 fixed: *BLANKS, length 0
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:4:L)=*BLANKS
     C                   EVAL      MSG='40 ['+S10+']'
     C     MSG           DSPLY
      * 41 fixed: indicator, length 1
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      IND=*ON
     C                   EVAL      %SUBST(S10:4:1)=IND
     C                   EVAL      MSG='41 ['+S10+']'
     C     MSG           DSPLY
      * 42 fixed: indicator, length 3
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      IND=*ON
     C                   EVAL      %SUBST(S10:4:3)=IND
     C                   EVAL      MSG='42 ['+S10+']'
     C     MSG           DSPLY
     C                   SETON                                        LR
