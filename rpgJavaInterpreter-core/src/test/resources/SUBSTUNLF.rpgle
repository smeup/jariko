      * jariko #1026: %SUBST on the left of EVAL, unlimited strings.
      * No IBM i counterpart: the expected values are those of jariko.
      * Without a length the string grows or gets shorter; with a
      * length the value is cut or completed, as for the others.
      * The strings are unlimited by UnlimitedStringTypeFlag.
     DU                S             10
     DN                S             10
     DA                S             10    DIM(3)
     DDS1              DS
     D FU                            10
     D F2                             3S 0
     DQD               DS                  QUALIFIED
     D QU                            10
     D QN                            10
     D Q2                             3S 0
     DIND              S              1N
     DI                S              5I 0
     DE                S              3
     DMSG              S             50
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)='12345'
     C                   EVAL      MSG='01 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      %SUBST(N:1)='ABC'
     C                   EVAL      MSG='02 ['+N+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:6)='x'
     C                   EVAL      MSG='03 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)='1'
     C                   EVAL      MSG='04 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=''
     C                   EVAL      MSG='05 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      I=4
     C                   EVAL      %SUBST(U:I)=U+'!'
     C                   EVAL      MSG='06 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:2)='XYZ'
     C                   EVAL      MSG='07 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:3)='1'
     C                   EVAL      MSG='08 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      %SUBST(FU:1)='ABC'
     C                   EVAL      MSG='09 ['+FU+']'
     C     MSG           DSPLY
     C                   EVAL      FU='HELLO'
     C                   EVAL      %SUBST(FU:3)='12345'
     C                   EVAL      MSG='10 ['+FU+']'
     C     MSG           DSPLY
     C                   EVAL      FU='HELLO'
     C                   EVAL      %SUBST(FU:6)='x'
     C                   EVAL      MSG='11 ['+FU+']'
     C     MSG           DSPLY
     C                   EVAL      FU='HELLO'
     C                   EVAL      %SUBST(FU:2:2)='XYZ'
     C                   EVAL      MSG='12 ['+FU+']'
     C     MSG           DSPLY
     C                   EVAL      %SUBST(QD.QN:1)='ABC'
     C                   EVAL      MSG='13 ['+QD.QN+']'
     C     MSG           DSPLY
     C                   EVAL      QD.QU='HELLO'
     C                   EVAL      %SUBST(QD.QU:3)='12345'
     C                   EVAL      MSG='14 ['+QD.QU+']'
     C     MSG           DSPLY
     C                   EVAL      QD.QU='HELLO'
     C                   EVAL      %SUBST(QD.QU:6)='x'
     C                   EVAL      MSG='15 ['+QD.QU+']'
     C     MSG           DSPLY
     C                   EVAL      QD.QU='HELLO'
     C                   EVAL      %SUBST(QD.QU:2:2)='XYZ'
     C                   EVAL      MSG='16 ['+QD.QU+']'
     C     MSG           DSPLY
     C                   EVAL      %SUBST(A(1):1)='ABC'
     C                   EVAL      MSG='17 ['+A(1)+']'
     C     MSG           DSPLY
     C                   EVAL      A(2)='HELLO'
     C                   EVAL      %SUBST(A(2):3)='12345'
     C                   EVAL      MSG='18 ['+A(2)+']'
     C     MSG           DSPLY
     C                   EVAL      A(2)='HELLO'
     C                   EVAL      I=2
     C                   EVAL      %SUBST(A(I):6)='x'
     C                   EVAL      MSG='19 ['+A(2)+']'
     C     MSG           DSPLY
     C                   EVAL      A(2)='HELLO'
     C                   EVAL      %SUBST(A(2):2:2)='XYZ'
     C                   EVAL      MSG='20 ['+A(2)+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      IND=*ON
     C                   EVAL      %SUBST(U:3)=IND
     C                   EVAL      MSG='21 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*BLANKS
     C                   EVAL      MSG='22 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:6)=*BLANKS
     C                   EVAL      MSG='23 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:3)=*BLANKS
     C                   EVAL      MSG='24 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*ZEROS
     C                   EVAL      MSG='25 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:6)=*ZEROS
     C                   EVAL      MSG='26 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:3)=*ZEROS
     C                   EVAL      MSG='27 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*ON
     C                   EVAL      MSG='28 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:6)=*ON
     C                   EVAL      MSG='29 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:3)=*ON
     C                   EVAL      MSG='30 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*OFF
     C                   EVAL      MSG='31 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:6)=*OFF
     C                   EVAL      MSG='32 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:3)=*OFF
     C                   EVAL      MSG='33 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*ALL'xy'
     C                   EVAL      MSG='34 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:6)=*ALL'xy'
     C                   EVAL      MSG='35 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:2:3)=*ALL'xy'
     C                   EVAL      MSG='36 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*HIVAL
     C                   EVAL      %SUBST(U:3)='x'
     C                   EVAL      MSG='37 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:3)=*LOVAL
     C                   EVAL      %SUBST(U:3)='x'
     C                   EVAL      MSG='38 ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:7)='x'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ENDMON
     C                   EVAL      MSG='39 '+E+' ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      U='HELLO'
     C                   EVAL      I=0
     C                   EVAL      %SUBST(U:I)='x'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ENDMON
     C                   EVAL      MSG='40 '+E+' ['+U+']'
     C     MSG           DSPLY
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      U='HELLO'
     C                   EVAL      %SUBST(U:4:3)='x'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ENDMON
     C                   EVAL      MSG='41 '+E+' ['+U+']'
     C     MSG           DSPLY
     C                   SETON                                        LR
